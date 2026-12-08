# 06 – Teknisk plan

> Bygger på kundens svar i tråden (Kim, 7 dec). Antaganden som väntar på svar på mina egna frågor är markerade med **(antagande)**.

## 1. Domänmodell (ER-diagram)

```mermaid
erDiagram
    STORE ||--o{ USER : "har anställda"
    STORE ||--o{ SUBMISSION : "tar emot"
    STORE ||--o{ ITEM : "äger"
    USER ||--o{ SUBMISSION : "registrerar"
    SUBMISSION ||--|{ ITEM : "innehåller"
    CATEGORY ||--o{ ITEM : "klassar"
    CONDITION_FACTOR ||--o{ ITEM : "ger faktor"
    ITEM ||--o{ AUDIT_LOG : "har historik"
    USER ||--o{ AUDIT_LOG : "utför"

    STORE {
        int Id PK
        string Name
        string City
        string Country
        bool IsActive
    }
    USER {
        int Id PK
        string Email
        string PasswordHash
        string DisplayName
        string Role "StoreStaff | Coordinator | Admin"
        int StoreId FK "null för Coordinator och Admin"
        bool IsActive
    }
    CATEGORY {
        int Id PK
        string Name
        decimal BasePrice
        bool IsActive
    }
    CONDITION_FACTOR {
        string Grade PK "A | B | C"
        string Description
        decimal Factor "A 1.0, B 0.7, C 0.4"
    }
    SUBMISSION {
        int Id PK
        int StoreId FK
        int CreatedByUserId FK
        datetime CreatedAt
    }
    ITEM {
        int Id PK
        string ItemNumber "unikt, skrivs på prislappen"
        int SubmissionId FK
        int StoreId FK
        string Brand "Kappahl | Newbie"
        int CategoryId FK
        string Size
        string Grade FK
        decimal BasePriceAtIntake "kopia av regeln vid registrering"
        decimal FactorAtIntake "kopia av regeln vid registrering"
        decimal SuggestedPrice
        decimal FinalPrice
        string AdjustmentReason "krävs om FinalPrice skiljer sig"
        string Status "OnSale | Sold | Recycled"
        int RegistrationSeconds "för mätvärde 2"
        datetime RegisteredAt
        datetime SoldAt
        datetime RecycledAt
    }
    AUDIT_LOG {
        int Id PK
        int ItemId FK
        int UserId FK
        string Action "Created | PriceAdjusted | Sold | Recycled"
        string OldValue
        string NewValue
        datetime Timestamp
    }
```

### Viktiga designbeslut
| Beslut | Varför (kundsvar) |
|---|---|
| `BasePriceAtIntake` och `FactorAtIntake` sparas på varje plagg | En ändrad prisregel ska bara gälla nya plagg (svar 6). |
| `SuggestedPrice` och `FinalPrice` är separata fält | Butiken får justera ±20 % och måste motivera (svar 5). |
| `AUDIT_LOG` | Systemet ska spara vem som ändrade vad och när (svar 8). |
| `SUBMISSION` med flera `ITEM` | En kund lämnar oftast in en påse med flera plagg (svar 2). |
| `ItemNumber` | Plagget kopplas till systemet med ett nummer på prislappen (svar 3). |
| `Brand` som enum med två värden | Bara Kappahl och Newbie tas emot (svar 4). |
| `User.IsActive` i stället för radering | När någon slutar inaktiveras kontot, plaggen ligger kvar (svar 1). |
| Nekade plagg sparas inte **(antagande)** | Plagg sämre än C tas inte emot (svar 4, 7). |

### Prisberäkning
```
Prisförslag = Category.BasePrice × ConditionFactor.Factor
Slutpris    = Prisförslag, eller justerat inom ±20 % med motivering
```
Exempel: Jacka, grundpris 300 kr, skick B → 300 × 0,7 = **210 kr**. Tillåtet slutpris: 168–252 kr.

## 2. Arkitekturskiss

```mermaid
flowchart LR
    subgraph Klient
        R[React + TypeScript<br/>Vite]
    end
    subgraph Server[".NET 10 Web API"]
        C[Controllers<br/>+ DTO:er + validering]
        S[Services<br/>affärsregler: pris, ±20 %, 60 dagar]
        D[Data<br/>EF Core DbContext + migreringar]
    end
    DB[(Databas<br/>SQL Server / PostgreSQL)]

    R -- "HTTPS + JWT" --> C
    C --> S --> D --> DB
```

- **Autentisering:** JWT med rollen och `StoreId` som claims.
- **Auktorisering:** policies per roll i controllers, och butiksfilter i service-lagret (personal ser bara rader där `StoreId` = sin egen).
- **Felhantering:** global middleware som ger ProblemDetails (400, 401, 403, 404, 409).
- **Drift:** Docker + docker compose, CI/CD med GitHub Actions.

## 3. API-endpoints

### Auth
| Metod | Endpoint | Roll | Beskrivning |
|---|---|---|---|
| POST | `/api/auth/login` | Alla | Logga in, får JWT |
| GET | `/api/auth/me` | Inloggad | Min profil, roll och butik |

### Butikspersonal
| Metod | Endpoint | Beskrivning |
|---|---|---|
| POST | `/api/price-suggestion` | Räkna ut prisförslag från kategori + skick (förhandsvisning) |
| POST | `/api/submissions` | Registrera en inlämning med ett eller flera plagg |
| GET | `/api/items?status=&search=` | Butikens plagg, sök på nummer, märke, storlek, kategori |
| GET | `/api/items/{id}` | Ett plagg (404 om annan butik) |
| PATCH | `/api/items/{id}/price` | Justera pris ±20 % med motivering (409 om sålt) |
| POST | `/api/items/{id}/sell` | Markera som sålt |
| GET | `/api/items/overdue` | Plagg som hängt i 60 dagar eller mer |
| POST | `/api/items/{id}/recycle` | Skicka till återvinning |
| GET | `/api/items/{id}/history` | Ändringshistorik för plagget |

### Samordnare
| Metod | Endpoint | Beskrivning |
|---|---|---|
| GET | `/api/categories` | Lista kategorier och grundpriser |
| POST | `/api/categories` | Ny kategori |
| PUT | `/api/categories/{id}` | Ändra grundpris (gäller bara nya plagg) |
| GET | `/api/condition-factors` | Lista skickfaktorer |
| PUT | `/api/condition-factors/{grade}` | Ändra faktor |
| GET | `/api/stats/stores?from=&to=` | Inlämnade, andel sålda, snittid på hängaren per butik |
| GET | `/api/stats/stores/{id}` | Detaljer för en butik |

### Admin
| Metod | Endpoint | Beskrivning |
|---|---|---|
| GET / POST | `/api/stores` | Lista / skapa butik |
| PUT | `/api/stores/{id}` | Ändra butik |
| PATCH | `/api/stores/{id}/deactivate` | Inaktivera butik |
| GET / POST | `/api/users` | Lista / skapa användare |
| PUT | `/api/users/{id}` | Ändra roll eller butik |
| PATCH | `/api/users/{id}/deactivate` | Inaktivera konto |

## 4. Behörighetsmatris

### Vad varje roll får göra
| Funktion | Butikspersonal | Samordnare | Admin |
|---|:---:|:---:|:---:|
| Logga in | ✅ | ✅ | ✅ |
| Registrera inlämning och plagg | ✅ egen butik | ❌ | ❌ |
| Se prisförslag | ✅ | ✅ | ❌ |
| Justera pris ±20 % med motivering | ✅ egen butik, ej sålda | ❌ | ❌ |
| Markera såld / återvinning | ✅ egen butik | ❌ | ❌ |
| Se plaggets historik | ✅ egen butik | ✅ | ❌ |
| Ändra kategorier och grundpriser | ❌ | ✅ | ❌ |
| Ändra skickfaktorer | ❌ | ✅ | ❌ |
| Se statistik per butik | ❌ | ✅ alla butiker | ❌ |
| Hantera butiker | ❌ | ❌ | ✅ |
| Hantera användare och roller | ❌ | ❌ | ✅ |

### Vilken data varje roll ser
| Data | Butikspersonal | Samordnare | Admin |
|---|---|---|---|
| Plagg | Bara sin egen butiks | Alla butikers (läsa) **(antagande)** | Inga |
| Prisjusteringar och motiveringar | Egen butik | Alla butiker | Inga |
| Kategorier, grundpriser, faktorer | Läsa | Läsa och ändra | Inga |
| Statistik | Ingen | Alla butiker | Ingen |
| Användare | Bara sig själv | Bara sig själv | Alla |
| Butiker | Sin egen | Alla (läsa) | Alla |

### Svar vid otillåten åtkomst
| Situation | Svar |
|---|---|
| Inte inloggad | 401 |
| Fel roll för funktionen | 403 |
| Personal frågar efter plagg i annan butik | 404 (avslöjar inte att plagget finns) |
| Ändra pris på sålt plagg | 409 |
| Justering över ±20 % eller utan motivering | 400 |
| Inaktiverat konto försöker logga in | 401 |

## 5. Mätvärden

| # | Mätvärde | Mål | Hur det mäts |
|---|---|---|---|
| 1 | Andel plagg sålda inom 30 dagar | ≥ 50 % (Kims mål, svar 9) | `Count(SoldAt - RegisteredAt ≤ 30 dagar) / Count(alla registrerade för ≥ 30 dagar sedan)` per butik |
| 2 | Tid för att registrera ett plagg | < 60 sekunder (svar 2) | Klienten mäter tiden från att formuläret öppnas tills plagget sparas, och skickar med den. Snittet per butik visas för samordnaren. |

Fler siffror i samordnarens översikt: antal inlämnade plagg och genomsnittlig tid på hängaren per butik (svar 9).

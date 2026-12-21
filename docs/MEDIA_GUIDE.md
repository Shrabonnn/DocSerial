# Screenshot, GIF ar video guide

`README.md` ei file gulo khoje. **Hubuhu ei nam ar folder-e** rakhle README-te nijei dekhabe.
Kono file na thakle GitHub-e bhanga chobi dekhabe, tai shob gulo dao ba README theke oi ghor muche dao.

```text
docs/
├── screenshots/
│   ├── app-icon.png
│   ├── patient/   01-home.png … 12-home-dark.png
│   └── admin/     01-today.png … 08-hospital-details.png
└── gifs/
    ├── booking-flow.gif
    ├── live-queue.gif
    └── admin-queue-control.gif
```

---

## 1. Screenshot neyar niyom

- **Ek-i phone/emulator** diye shob nao, jate shob chobi ek size hoy. Pixel 7 emulator (1080 × 2400) bhalo.
- **Light mode**-e nao (shudhu `12-home-dark.png` dark mode-e).
- Status bar porishkar rakho: emulator e **Demo mode** chalu koro (Settings → System → Developer options → System UI demo mode), tahole ghori 12:00, full battery, kono notification icon thake na.
- Asol moto **demo data** rakho: 3–4 ta department, 5–6 jon doctor, kichu booking. Backend-e `npm run seed` chalale hoy.
- Nijer asol phone number, email ba password jeno chobite na thake.
- Format **PNG**. Emulator-er side toolbar-er camera button ba Android Studio → Logcat pasher **Screen capture**.

### Patient (`docs/screenshots/patient/`)

| File | Ki dekhabe |
|---|---|
| `01-home.png` | Home: hospital-er nam, greeting, upcoming booking-er serial slip, sitting today |
| `02-doctors.png` | Doctors tab: departments list (search khali) |
| `03-doctor-detail.png` | Ekjon doctor: fee, room, session card gulo, ekta select kora |
| `04-confirm-booking.png` | Confirm booking: doctor, session, patient, "change until" banner |
| `05-booking-confirmed.png` | Booking confirmed: boro serial number |
| `06-live-queue.png` | Live queue cholche: patients ahead, ETA, track bar |
| `07-your-turn.png` | Amber "It's your turn" screen, countdown cholche |
| `08-my-bookings.png` | My bookings: Upcoming tab, 2–3 ta booking |
| `09-profile.png` | Profile tab: profile card, family list, settings |
| `10-my-profile.png` | My profile: chobi shoho, "More details" section porjonto scroll kora |
| `11-notifications.png` | Notifications: kichu unread (amber) row shoho |
| `12-home-dark.png` | Home, **dark mode**-e |

### Admin (`docs/screenshots/admin/`)

| File | Ki dekhabe |
|---|---|
| `01-today.png` | Today: hospital-er boro nam, stats, sessions |
| `02-live-now.png` | Live now: kichu running session card |
| `03-queue-control.png` | Queue control: current patient + waiting list |
| `04-manage.png` | Manage: doctors list |
| `05-weekly-schedule.png` | Ekjon doctor-er weekly schedule |
| `06-reports.png` | Reports: 7 din |
| `07-staff.png` | Staff and invitations |
| `08-hospital-details.png` | Hospital details form |

### App icon (`docs/screenshots/app-icon.png`)
512 × 512 PNG. Launcher icon na thakle eta muche dao: README-r shobar upore `<img src="docs/screenshots/app-icon.png" ... />` line ta.

---

## 2. GIF (`docs/gifs/`, protiti 5–10 second)

README-r "Demo" ongshe tin ta chhoto GIF ache. GitHub GIF nijei chalay.

| File | Ki record korbe |
|---|---|
| `booking-flow.gif` | Doctor kholo → session select → patient → Confirm → serial number |
| `live-queue.gif` | Live queue screen, admin "call next" chaple number kome jay, tarpor "It's your turn" |
| `admin-queue-control.gif` | Queue control: Start → Call next → Done → walk-in add |

**Kivabe banabe:**
1. Emulator-er side toolbar → **⋯** (Extended controls) → **Record and playback** → **Start recording**. Shesh hole **Stop**, tarpor **Save** e **GIF** format beche nao.
   (ba phone-er screen recorder diye MP4 nao, tarpor https://ezgif.com/video-to-gif e GIF banao)
2. Width **320 px**, **12–15 fps**. Protiti GIF **5 MB-er niche** rakho, na hole README dhire khulbe.

---

## 3. Full demo video (README-r upore)

Boro MP4 **repo-te rakhbe na** (repo bhari hoy, ar README-te repo-r MP4 chole na). GitHub-e upload korar niyom:

1. 1–2 minute-er video record koro, **MP4**, **100 MB-er niche** (free account-er shima). Ekta golpo dhore: patient booking → admin queue chalay → patient "It's your turn" pay.
2. GitHub-e `README.md` khulo → pencil (Edit) chapo.
3. `https://github.com/user-attachments/assets/REPLACE-WITH-YOUR-VIDEO-LINK` line ta muche dao, oi jaygay MP4 file ta **drag kore chhere dao**.
4. GitHub nijei upload kore ekta `https://github.com/user-attachments/assets/...` link boshabe. Link ta tar nijer line-e thakte hobe.
5. **Commit changes** chapo. README-te video player dekhabe.

YouTube-e dile: `[![Demo](docs/screenshots/patient/01-home.png)](https://youtu.be/VIDEO_ID)` erokom thumbnail link dao.

---

## 4. Shesh-e

```bash
git add README.md docs/
git commit -m "Add README screenshots and demo"
git push
```

GitHub-e repo khule dekho shob chobi dekhache kina. Kono chobi bhanga dekhale file-er nam ba folder bhul ache (boro/chhoto hater okkhor-o mile hote hobe).

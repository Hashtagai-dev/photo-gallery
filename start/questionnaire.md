# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who will use it?**
- a) ★ My family / friends, on our own server
- b) Many customers (a photo service we sell)

→ b: storage quotas, plans, abuse handling, a much bigger infrastructure.

**2. About how many photos and videos, in total?** (for example 50,000 photos and 2,000
videos, about 500 GB)

→ The storage plan and the hardware for processing.

**3. Must phones back up automatically?**
- a) ★ Yes (Android and iPhone)
- b) No, people upload from the computer

**4. Should it find photos by what's in them ("beach", "cake") and by people's faces?**
- a) ★ Yes, both
- b) Only by what's in them
- c) No

→ a/b: the ML service; faces have privacy implications (`architecture/security.md`).

**5. Where will the files live?**
- a) ★ Disks on our own server
- b) Cloud storage (S3, Backblaze B2…)

**6. Will people share albums with others who don't have an account?**
- a) ★ Yes, by link
- b) No

**7. Is there an existing library to import?** (Google Takeout, iCloud, a folder of files)
- a) Yes → an import tool that reads the sidecar JSON / XMP for dates and albums
- b) ★ No

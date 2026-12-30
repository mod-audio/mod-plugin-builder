# CLAUDE-LOG — mod-plugin-builder

Append-only contributor log. See `mod-publishing-ops/CLAUDE.md`, "Contributor log".

---

## 2026-10-02 — João (joao@mod.audio), MacBook (Apple Silicon) — local toolchains + MIDI Display

Sessions 2026-09-30 → 2026-10-02. No changes to this repo's code; this entry records use and bugs.

- **Toolchain images** built with `docker/Dockerfile` under Colima (arm64, 6 CPU / 6 GB / 150 GB):
  `mpbi_moddwarf-new`, `mpbi_modduox-new`, `mpbi_modduo-new` — ~40–45 min each.
- **Bug 1 — isl download 403.** `libisl.sourceforge.io` returns 403 for `isl-0.20`; ct-ng 1.25 (all
  `-new` platforms) fails in "Retrieving needed toolchain components". `bootstrap.sh` only has the
  Launchpad workaround for ct-ng 1.24. Worked around by adding, before the bootstrap `RUN`:
  `wget https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/isl/0.20-1/isl_0.20.orig.tar.xz
  -O /root/mod-workdir/download/isl-0.20.tar.xz`.
- **Bug 2 — `target=toolchain` never finishes for buildroot-2016.02 platforms** (Duo, Duo X, Dwarf):
  `.clean-install.sh` runs `sed -i … staging/usr/lib/*.la` with no `.la` files present → sed exits
  2 under `set -e`. `docker-mount.sh` uses `target=toolchain`, so it is broken for these platforms.
  Worked around with `target=minimal`.
- Patched Dockerfile kept outside the repo at `~/mod-workdir-logs/docker-mac/` on João's Mac.
  Upstream fixes proposed in NOTES-FOR-GIANFRANCO.md (mod-publishing-ops); not made here.
- **MIDI Display** (`vallsv-midi-display`, recipe unchanged) built for all three platforms; installed
  via `/sdk/install` on João's Dwarf, Duo X and Duo; instantiated in mod-host on each and removed
  again; João confirmed it displays MIDI correctly.

## 2026-10-07 — João (joao@mod.audio), MacBook (Apple Silicon) — Portal manual + description

- Branch `joao/portal-docs`: `plugins/package/portal-lv2/` gets `documentation.pdf` (user manual,
  exported from the Portal Google Doc) installed into `portal.lv2/modgui/` with a
  `modgui:documentation` entry for Portal Sink and Source ("See documentation"), and
  `01_manual-description.patch` replacing both plugins' `rdfs:comment` with the manual's
  "What Portal Does" text. Upstream falkTX/portal-lv2 unchanged (`0c3599f`).
- Built with the local Docker toolchains for moddwarf-new, modduox-new, modduo-new; TTL validated
  with rapper. Installed via mod-ui `/sdk/install` (multipart field `package`, base64 tgz) on João's
  Dwarf, Duo X and Duo: description shown, PDF served (md5 match), both plugins load/unload cleanly.
- Dev publish attempted from this branch: rejected by pipeline-dev (`'project_id' was unexpected`),
  see mod-plugin-publisher/CLAUDE-LOG.md and NOTES-FOR-GIANFRANCO.md. **The dev publish must be run
  with this branch checked out**, since publish.py packages the local recipe folder.

## 2026-10-19 — João (joao@mod.audio), MacBook (Apple Silicon) — dm-TimeWarp v0.1.2 pin (PR #214)

- Branch `joao/dm-timewarp-0.1.2` (`f9962c9`), **PR #214** to master: `DM_TIMEWARP_VERSION`
  `fdbc753` (v0.1.0) → `16bc2259e0037aadf796461436e65d43bd8c8628` (Dave Mollen's latest, v0.1.2).
  Upstream change is TTL only: LV2 port groups + `minorVersion 1` / `microVersion 2` (v0.1.0 declared
  none, so devices couldn't see it as an update). Same 28 controls; manual unchanged.
- Built with the local Docker toolchains for moddwarf-new, modduox-new, modduo-new, recipe identical
  to the PR. Tested on João's Dwarf, Duo X, Duo (USB audio off): reports 1.2,
  manual served (identical to Dave's PDF), sweep of all 28 controls + worst case (8 voices, density 8)
  + bypass ×4 with **0 xruns**; DSP with TimeWarp at defaults 19.6% / 9.2% / 24.6%, worst case
  29.6% / 12.0% / 48.1%; GUI renders. Dwarf: old "TimeWrap test" pedalboard restores 28/28 values and
  4/4 cables.
- Going to the **main store** (`stable: true`, João's call), but **not published**: still needs João's
  sound check, factory presets, `pablito` out of `dm-timewarp.json` (Gianfranco) and the `project_id`
  answer. See mod-publishing-ops `JOAO-NOTES.md` (dm-TimeWarp).

## 2026-10-27 — João (joao@mod.audio), MacBook (Apple Silicon) — max-gen-zwabo pin for MIRRORZz (PR #215)

- Branch `joao/zwabo-mirrorz-pin`, **PR #215** merged by João (`c4abcf8`): `MAX_GEN_ZWABO_VERSION`
  `97047bc` → `f005a9724bc5230b15e61f8266c5939d5b139078` (merge of max-gen-plugins PR #7).
- `f005a97` has the same tree as `bf31d80`, the MIRRORZz build tested on Dwarf, Duo X and Duo (2026-10-16), presets
  on the Dwarf (2026-10-21). From `97047bc` to `f005a97` only MIRRORZz files and `CLAUDE-LOG.md` change, so the other
  six zwabo bundles build as before.
- MIRRORZz main-store requirements present at `f005a97`: PDF manual (`custom-ttl/zwabo-mirrorz/modgui.ttl:11`),
  6 factory presets, stereo port group on the audio ports.
- Going to the **main store** (`zwabo-mirrorz.lv2` `"stable": true`, publisher PR #5); other zwabo bundles stay beta.
  **Not built from this recipe and not published yet.**

## 2026-10-27 — João (joao@mod.audio), MacBook (Apple Silicon) — max-gen-zwabo pin for MIRRORZz port groups (PR #216)

- **PR #216** merged by João (`526f240`): `MAX_GEN_ZWABO_VERSION` `f005a97` → `32ca3299ac30c89f67af971d46de5d1563d17c89`
  (merge of max-gen-plugins PR #8: MIRRORZz control port groups Reverse / Speed / Tone & Mix). TTL only.
- Correction to the PR #215 entry above: at `f005a97` MIRRORZz had only its audio stereo group, no control groups,
  so it did not yet meet the port-groups rule. It does at `32ca329`.
- Dwarf: groups valid in mod-ui, settings panel checked by João and by headless screenshot, presets load, 0 xruns.
  **Not built from this recipe and not published yet.**

## 2026-10-27 — João (joao@mod.audio), MacBook (Apple Silicon) — max-gen-zwabo at -O2 (PR #217)

- Builder-recipe build of `526f240` gave **5–7 xruns each time MIRRORZz was added** to a board on the Dwarf
  (v1.14.0.3366, 128 frames); wiring, running, presets, bypass and remove: 0. The direct source build had none.
- Cause found: the recipe passes buildroot's `TARGET_CXXFLAGS`, which append `-O3` (`BR2_OPTIMIZE_3=y`) after DPF's
  `-O2`. MIRRORZz allocates two 7.2M-frame stereo float buffers (~115 MB, `gen_exported.cpp:169,175`) and genlib
  clears them with a byte loop (`genlib.cpp:96`). GCC 9.4 at -O3 vectorises it. Add tests, 6 runs each: -O3 5/6 with
  xruns; -O3 without loop→memset 5/6; -O3 without vectorisation 0/6; -O2 0/6. Running DSP the same (~18% on the board).
  The flags the toolchain wrapper injects (`-mcpu=cortex-a35`, `-D__MOD_DEVICES__`, …) are the same in both builds.
- **PR #217** merged by João (`9442804`): `CFLAGS`/`CXXFLAGS` = buildroot's + `-O2` for all seven zwabo bundles.
  Built through the recipe for moddwarf-new and modduox-new (compile ends in -O2). Dwarf: 0 xruns on 6 adds,
  6 presets, bypass ×4.
- modduo-new does not build in the local Apple Silicon Docker (`lv2_ttl_generator: Exec format error`); the unchanged
  recipe fails the same way, so it is local, not this change.
- `publish-plugin --check` passed (`zwabo-mirrorz.lv2` main store, other six beta; 8 warnings: no `updated_toolchain`,
  no `image_required`). **Not published.** Open: the cloud recompiles on its own toolchain; which GCC it uses with
  `updated_toolchain` unset is not known, so the store build must get the same add test after publishing.

## 2026-11-04 — João (joao@mod.audio), MacBook (Apple Silicon) — new recipe: jtbasssynth (JTBassSynth)

- New package `plugins/package/jtbasssynth/jtbasssynth.mk`: JTBassSynth by Jonas Temple, monophonic pitch-tracking
  bass synth, https://github.com/jtemple967/JTBassSynth, pinned to `268f847fadc0975d02e37e69586c2614e973bc10`
  (2026-10-25, "Added license file"). Licence GPL-3.0-or-later (`LICENSE`, README § License). Plain C, LV2, the
  plugin's own Makefile (`make install INSTALL_DIR=...`). Same recipe as João's local one of 2026-10-22 (which pinned
  `9c8e047`); only the pin changed.
- Since `9c8e047` the author changed the URI from `urn:jtbasssynth:bass-synth` to
  `https://github.com/jtemple967/JTBassSynth` and the licence from ISC to GPL-3.0; DSP code unchanged.
- Built locally (Docker, `mpbi_<platform>` images) for moddwarf-new, modduox-new, modduo-new: all OK.
- Device test (`~/mod-workdir-logs/test-jtbass.sh`; old 1.0 with the old URI uninstalled first on each unit):
  10 controls, GUI complete, **no presets, no documentation, no port groups** (fine for beta, needed for main store).
  - Dwarf v1.14.0.3368, 128 frames: DSP ~13% → ~25% (max 29.9%), 0 new xruns through sweep, 8 voices, worst case,
    bypass ×4.
  - Duo X v1.14.0.3364: ~7% → 10–14%, 0 xruns.
  - Duo v1.14.0.3364: ~12% → ~26% (max 30.1%), **1 xrun at the first add after install**, none in 10 more
    remove/add cycles. João: acceptable on the Duo.
  - Listen check on the Dwarf (João): good; the tracker sometimes jumps octaves, something for the author to improve.
- Target: beta (`"stable": false`), project JSON in mod-plugin-publisher.

## 2026-11-11 — João (joao@mod.audio), MacBook (Apple Silicon) — new recipe: hvcc-freezer (Freezer) — ON HOLD

- New package `plugins/package/hvcc-freezer/hvcc-freezer.mk`: Freezer by Jacube (forum) / GitHub `Battery-not-included`
  (maker field `J.Velcl@seznam.cz`, brand `BattNotIncluded`; same person per João), from `mod-audio/hvcc-plugins`
  `plugins/BatteryNotIncluded-Freezer` (PR #1, merged 2024-10-03) + `custom-ttl/BatteryNotIncluded-Freezer`
  (`8951053`, 2024-10-11), pinned to `8951053f960e5cfb780cacc38631037e1c6b83b7`. Licence ISC (repo `LICENSE`,
  `plugin.json`). URI `urn:hvcc:Freezer`, bundle `Freezer.lv2`. Forum: https://forum.mod.audio/t/freezer-freeze-your-tone-forever/10848
- Recipe follows `sensorium-plugins` (deps `dpf hvcc`, builds only Freezer, not the hvcc-plugins top Makefile), plus
  `-DDISTRHO_PLUGIN_USES_CUSTOM_MODGUI=1`: with `"enable_modgui": true` the builder's DPF (`6b04262`) generates a
  modgui and fails on `DISTRHO_UI_DEFAULT_WIDTH` (the DPF pinned by hvcc-plugins, `fc4ad61`, guarded it with
  `DISTRHO_PLUGIN_HAS_EMBED_UI`). The modgui comes from `custom-ttl` anyway.
- Local builds (Docker `mpbi_<platform>`, `~/mod-workdir-logs/build-freezer.sh`) OK for modduo-new, modduox-new,
  moddwarf-new. Local-only workarounds, not in the recipe: the `hvcc` package is an x86_64 binary (replaced by hvcc
  0.12.1 from PyPI in the arm64 container); the Duo's 32-bit ARM ttl generator run through `qemu-arm-static`.
- Dwarf v1.14.0.3370, 128 frames (`~/mod-workdir-logs/test-freezer.sh`): 0 xruns in all steps, DSP ~16%, GUI OK.
  **But João's listen check: big gain increase.** Cause: the repo's `plugin.pd` is an older Freezer with 7 parameters
  (attack, decay, dry, freeze, mode, speed, wet; checked in the hvcc 0.12.1 output), while `custom-ttl/.../Freezer_dsp.ttl`
  declares 12 controls and is byte-identical to the TTL in Jacube's May 14, 2024 build (with layers). Ports are
  mismatched (e.g. the TTL "decay" knob, 0–2000, drives `dry`; "layers", 1–6, drives `wet`). The test only checked
  CPU/xruns/GUI, not output level.
- **On hold** until Jacube sends his current Pd patch (message drafted for João 2026-11-11); then a PR to hvcc-plugins,
  a new pin here, rebuild, tests on all three units. Branch `joao/freezer` (local, not pushed).
- Dwarf restored to Jacube's `hvcc-Freezer.lv2` (May 14, 2024, from his forum Drive link, copy in
  `~/mod-workdir-logs/freezer-jacube-dl/`).

## 2026-11-16 — João (joao@mod.audio), MacBook (Apple Silicon) — srmourasilva-plugins pin → 8317269 (Tetr4 switch 1.1, main store)

- `plugins/package/srmourasilva-plugins/srmourasilva-plugins.mk`: pin `1d37ffa` → `8317269cc064493c6cf9b8c2e937153470f3d324`
  (SrMouraSilva/plugins-lv2 `master`, 2026-11-13, merge of the author's PR #6 `feature/custom-label`, which took in
  João's #7 manual + 4 factory presets + description, #8 labels after state restore, #9 HMI WidgetControl optional so
  Tetr4 loads on the MOD Duo). Licence now Apache-2.0 (author's relicence in #6, sole contributor).
- Against João's 2026-11-13 test commit `057f981` (fork jon281092), `8317269` changes for Tetr4 only
  `lv2:minorVersion` 0 → 1 and removes the manual's source files (`docs/`, not installed); the author also made
  Gossiper's HMI WidgetControl optional (same fix as #9) and bumped it to 1.1. Recipe otherwise unchanged.
- Built locally (Docker, `mpbi_<platform>`) for moddwarf-new, modduox-new, modduo-new: all OK.
- Device test of this commit (`~/mod-workdir-logs/test-tetr4.sh`), Dwarf v1.14.0.3370, 128 frames: documentation
  served (PDF md5 = bundle), 4 factory presets load with the expected DIP grids and labels, preset switching by
  selectors and combobox, bypass ×4, GUI renders (no broken images), 0 xruns throughout, DSP ~12%.
  Duo X and Duo were tested on `057f981` on 2026-11-13 (same Tetr4 code), not on this commit.
- mod-ui reports `stability: testing` for this build: its rule (`mod-ui utils/utils_lilv.cpp`, odd
  `minorVersion` = testing) applied to the author's 1.1; the beta 1.0 showed `experimental`.
- Target: `tetr4-switch.lv2` → main store (`"stable": true`); `gossiper.lv2` stays beta.

## 2026-11-17 — João (joao@mod.audio), MacBook (Apple Silicon) — hvcc-freezer: Jacube's current patch, Dwarf test — still ON HOLD (licence)

- Jacube confirmed (forum DM to João): @Jacube = maker `J.Velcl@seznam.cz` = brand `BattNotIncluded` = GitHub
  `Battery-not-included`; left the maker name to MOD → João: show **"Jacube"**. ISC OK **not yet received** (João asking again).
- Jacube's patch: `pd_mod.zip` from his Drive (https://drive.google.com/file/d/16UyAj1bPuXD2b4pq7kGkmfnf8yIjL2qR/view,
  11-11), also holds Arcade and WOW (not looked at). `freezer/freezer29.pd` (2024-05-19): 12 `@hv_param`, names,
  ranges and defaults equal to `custom-ttl/BatteryNotIncluded-Freezer/Freezer_dsp.ttl`; vanilla objects only; the
  TTL and 9 modgui files in the zip are byte-identical to `hvcc-plugins` `8951053`.
- `mod-audio/hvcc-plugins` branch `joao/freezer-current-patch`, commit `cdf532a` (**local only, not pushed** until the
  ISC OK): `plugin.pd` ← `freezer29.pd`; maintainer `J.Velcl@seznam.cz` → `Jacube` in `plugin.json` and the TTL.
- Local builds of `cdf532a` (scratch recipe with `SITE_METHOD = local`, `~/mod-workdir-logs/freezer-cdf532a/`): OK on
  modduo-new, modduox-new, moddwarf-new. Parameter order in the `.so` = TTL ports 3–14.
- Dwarf v1.14.0.3370, 128 frames, **new pedalboard** (only the default Gain2x2), `test-freezer.sh` on our build
  (loaded `.so` md5 `81383d9a85dbffbd705f7470d3c91e19`): install, 12 controls, modgui, sweep, latch/moment freeze,
  8 retriggers, 6 layers, worst case, bypass x4: **0 new xruns**, DSP ~12% → 17–19% (max 22%), GUI OK.
  João by hand: freeze works with the plugin's freeze switch.
- Not done: output-level comparison (new `test-freezer-level.sh`; our run had no input signal; it also held `freeze 1`
  instead of tapping 1→0 like the GUI, which likely never triggers latch — my inference). João's gain-jump listen
  check still to answer.
- Test tooling fixes: `modws.py send` now waits for mod-ui's `loading_end` (before, parameter changes sent right after
  connecting were lost — so the control steps of the 11-11 Freezer test, and other `test-*.sh` runs, may not have
  applied); `require-empty-board.sh` guard; `test-freezer.sh` takes `OUT=<bundle dir>`.
- Dwarf state: Jacube's `hvcc-Freezer.lv2` **uninstalled** (`/package/uninstall` needs the full path); our
  `Freezer.lv2` (`cdf532a`) installed in its place (same URI). Freezer on João's new, unsaved board.

## 2026-11-18 — João (joao@mod.audio), MacBook (Apple Silicon) — jtbasssynth pin → 2923878 (store description without brand)

- `plugins/package/jtbasssynth/jtbasssynth.mk`: pin `268f847` → `2923878743c1d67a0e9878163aa1bc7c8e7ffeed`
  (jtemple967/JTBassSynth, merge of João's PR #1, merged by the author 2026-11-18).
- Against `268f847` this changes only `JTBassSynth.ttl` `rdfs:comment` (drops "modeled on MXR-style bass synth
  pedals", now matching the author's README, `587c891`) and `README.md`. DSP code unchanged. `lv2:minorVersion 1`,
  `lv2:microVersion 0` unchanged.
- Target: stays beta (`"stable": false`).
- Built locally (Docker, `mpbi_<platform>`) for moddwarf-new, modduox-new, modduo-new: all OK; each `JTBassSynth.so`
  md5-identical to the previous local build, TTL carries the new description.
- Device test, Dwarf v1.14.0.3370, default board (Gain2x2 only), 128 frames: store 1.0 uninstalled
  (`/root/.lv2/JTBassSynth.lv2`), this build installed; new description shown by mod-ui; 10 controls, GUI complete;
  sweep, 8 voices, worst case, bypass ×4: 0 xruns, DSP max 26.4% (board baseline ~20% before install). Parameter
  values read back after the reset step, so control changes reached the plugin. Listen check (João): fine, octave
  jumps seem better. Duo X and Duo not retested (binary identical to the 11-10 build tested there).

## 2026-11-18 — João (joao@mod.audio), MacBook (Apple Silicon) — hvcc-freezer: pin ef94a66 (Jacube's current patch), off hold

- Jacube OKed the ISC licence (João). João got write access to `mod-audio/hvcc-plugins` (Gianfranco); PR #2
  (`cdf532a`) merged as `ef94a66406667e658d93034bbfcd9ec0de125bee`, tree identical to `cdf532a`.
- `plugins/package/hvcc-freezer/hvcc-freezer.mk`: pin `8951053` → `ef94a66`. Branch `joao/freezer` merged with master.
- Listen check on the Dwarf (`cdf532a` build, default board): João: "everything sounds about right"; more testing
  from the community during beta.
- Target: beta (`"stable": false`).
- Local builds of `ef94a66` from this recipe (GitHub download; LOCAL ONLY workaround: hvcc 0.12.1 from PyPI, since
  the builder's x86_64 hvcc can't run in the arm64 images; Duo ttl generator through qemu): OK on modduo-new,
  modduox-new, moddwarf-new. Against the 11-17 `cdf532a` builds (same source tree): TTL/modgui identical, `.so` same
  size and strings, 14 (Duo) / 92 (Duo X) / 38 (Dwarf) bytes differ; cause not established.
- Device tests of the `ef94a66` builds (`test-freezer.sh`, default board with Gain2x2 only, 128 frames): install,
  12 controls, modgui images, sweep, latch/moment freeze, 8 retriggers, 6 layers, worst case, bypass x4, GUI;
  parameter values read back after reset.
  - Duo v1.14.0.3364: **0 xruns**, DSP ~24% (baseline 12%), max 36.7% right after add, 25–31% after.
  - Duo X v1.14.0.3364: **0 xruns**, DSP 10–12% (baseline 7.7%).
  - No input signal in the automated test; João: automated result enough for beta on the Duo (11-18).

## 2026-11-19 — João (joao@mod.audio), MacBook (Apple Silicon) — nhe-taj-mahal + nhe-taj-mahal-stereo (Taj Mahal), new, beta

- Two new packages, the author's own recipes (Niels Hunefeld / New Horizon Electronics, forum "Whythisreason",
  https://github.com/Kiwooky/NHE-Taj-Mahal, MIT; DPF as a submodule), both pinned to `f87e733` (mono 1.0.3, LV2 2.3;
  stereo 1.0.1, LV2 2.1). Replaces the 10-16 branch that pinned `d757708` (1.0.2), mono only.
- Target: beta (`"stable": false`). Seven factory presets each; no documentation file; no port groups (soft for beta).
- Known: the mono bundle also carries `nhe-taj-mahal_dsp.dylib` (124 KB, macOS build): the author's repo tracks `bin/`
  and `make install` copies it. Not loaded (TTL points at the `.so`). Fix offered: Kiwooky/NHE-Taj-Mahal PR #3; move the
  pin once it is merged.
- Local builds (`~/mod-workdir-logs/build-taj.sh <pkg>`) OK on moddwarf-new, modduox-new, modduo-new.
- Device tests (`test-taj.sh`, default board with Gain2x2 only, 128 frames, v1.14.0): install, 11 controls, modgui
  images, sweep, worst case, bypass x4, 7 presets, headless GUI: **0 xruns** everywhere.
  - Dwarf: mono +9% DSP (max 25.7%), stereo +8% (max 25.3%).
  - Duo X: mono +4% (max 12.5%), stereo +4% (max 12.6%, settled lower).
  - Duo: mono +13% (max 30.9%), stereo +12% (max 29.3%).

## 2026-11-25 — João (joao@mod.audio), MacBook (Apple Silicon) — Freezer: licence + brand

- `hvcc-freezer` pin `ef94a66` → `a78b8fe` (mod-audio/hvcc-plugins PR #3): `Freezer_dsp.ttl` gets
  `doap:license <http://spdx.org/licenses/ISC.html>` (Jacube confirmed ISC by forum DM) and `mod:brand "Jacube"`
  (was `BattNotIncluded`, over the verifier's 11 characters). Fixes the two verifier warnings Gianfranco reported 11-23.
- Built locally (`~/mod-workdir-logs/build-freezer.sh`) for modduo-new, modduox-new, moddwarf-new: all OK, built TTLs
  carry the licence and brand.
- Dwarf (v1.14.0.3370, 128 frames) `test-freezer.sh`: unit shows brand "Jacube", 12 controls; DSP 12.3% baseline →
  ~17–19% with Freezer, max 21.4%; 0 xruns through control sweep, latch/moment freeze, 6 layers, worst case, bypass;
  GUI renders, 0 broken images. Duo and Duo X not re-tested (TTL-only change; DSP unchanged since `ef94a66`).

## 2026-11-25 — João (joao@mod.audio), MacBook (Apple Silicon) — srmourasilva-plugins pin → 212147e (Gossiper 1.21, main store)

- `plugins/package/srmourasilva-plugins/srmourasilva-plugins.mk`: pin `8317269` → `212147eb5c07697f13d91c9f075f9e0867add08f`
  (SrMouraSilva/plugins-lv2 `main`, the author's new default branch; last merge PR #16 `feature/gossiper-manual`,
  2026-11-20). 149 commits: two new plugins (hept7 switch, kill switch, not in this recipe's bundles), MIDI and display
  widgets, per-plugin recipes under `store/`. The upstream `install` target still builds and installs everything and
  copies no `docs/`; recipe otherwise unchanged, bundles still `gossiper.lv2 tetr4-switch.lv2`.
- Target: **`gossiper.lv2` → main store** (`"stable": true`), published alone (`--bundles gossiper.lv2`). Tetr4 also
  moves on this pin (1.1 → 2.17: HTML manual instead of PDF, MIDI out, new GUI) but is **not** republished: João is
  asking the author first.
- Main-store requirements for Gossiper: documentation `modgui:documentation <modgui/manual.html>` (self-contained HTML,
  3.7 MB, kept as HTML: João); 8 port groups; **factory presets waived by João (2026-11-25)**. Brand stays
  `SrMouraSilva` (store shows "SrMouraSilv", as for Tetr4: João).
- Built locally (`~/mod-workdir-logs/build-gossiper.sh`) for moddwarf-new, modduox-new, modduo-new: all OK.
- `~/mod-workdir-logs/test-gossiper.sh` on local builds, 128 frames, default board (Gain2x2 only): documentation served
  as `text/html` (md5 = bundle) and renders (45 embedded images; the one "broken" `<img>` has no `src`); footswitches
  1-7, potentiometers 1-4, bypass x4: **0 xruns** on all three. DSP: Dwarf ~12-14% (baseline 11.7%), Duo X ~7%
  (6.9%), Duo ~14% (12.0%). GUI renders, no broken images.
- João by hand: Dwarf and Duo X: documentation opens, renamed footswitch label shown in the screen pop-up,
  "Assign to notify" works. Duo: documentation opens, no pop-up (disabled on the Duo by the author, `753e1f8`),
  Gossiper loads (the HMI fix); notify/CV "I guess yes" (João), not checked closely.
- Tetr4 2.17 regression run on the Dwarf (`test-tetr4.sh`): 4 factory presets load with the right DIP grids and labels,
  switching and bypass OK, 0 xruns. The Dwarf now has this local Tetr4 build installed instead of the store one.

## 2026-12-02 — João (joao@mod.audio), MacBook (Apple Silicon) — jtbassmidi (JTBassMIDI), new, beta

- New `plugins/package/jtbassmidi/jtbassmidi.mk`, a copy of `jtbasssynth.mk` (same author, same plain C + Makefile
  with `install INSTALL_DIR=`). Pin `c0b47b3f6890d9ab4b720f79aee4cccbd7feef17` (jtemple967/JTBassMIDI `main`,
  2026-10-25). Bundle `JTBassMIDI.lv2`.
- JTBassMIDI by Jonas Temple (jtemple0967 on the forum, t/13596): bass-to-MIDI converter, companion to JTBassSynth.
  Licence GPL-3.0 (`LICENSE`, TTL `doap:license`); brand "JT", label "Bass MIDI"; version 1.0.
- Target: **beta** (`"stable": false`). No presets, port groups or documentation file (soft for beta, flagged).
- Built locally (`~/mod-workdir-logs/build-jtbassmidi.sh`, Docker `mpbi_<platform>` under Colima) for moddwarf-new,
  modduox-new, modduo-new: all OK, no compiler warnings.
- `~/mod-workdir-logs/test-jtbassmidi.sh` on the local builds, 128 frames, new board (Gain2x2 only), wired in series
  (capture_1 → JTBassMIDI → Gain2x2 In1+In2, direct lines removed); 6 controls swept, Hold on in Normal/Latch/Stack
  with Release, Enabled off/on, worst case, bypass ×4; GUI complete (9 controls + footswitch), no broken images.
  Dwarf v1.14.0.3373: 0 xruns, DSP max 24.8% (baseline 13.9%). Duo X v1.14.0.3370: 0 xruns, max 10.0% (7.3%).
  Duo v1.14.0.3364: 1 xrun counted when the plugin was added, none after; max 20.4% (13.3%).
- Not yet done: João's listen check (bass → JTBassMIDI → FluidStrings on the MIDI out); left for later.

## 2026-12-03 — João (joao@mod.audio), MacBook (Apple Silicon) — Taj Mahal + Taj Mahal Stereo: 1.0.6 / 1.0.4, MOD's fork, online manual

- Branch `joao/taj-mahal-main`, for the main-store promotion. Both recipes: `_SITE` → `mod-audio/NHE-Taj-Mahal`, pin `f87e733` → `518996e`
  (Niels' 1.0.6 / Stereo 1.0.4 = 2.6 / 2.4 on units: port groups, manual, `mod:brand`, no `.dylib`).
- `01_online-manual.patch` (both): `modgui:documentation` opens `modgui/manual.html`, a page that forwards to the manual for that
  version on https://mod-audio.github.io/NHE-Taj-Mahal/. The author's PDF is left out of the bundle. João, 2026-12-03: HTML manual
  (no PDF waiver), online, link added in the recipe; a pull request to Niels follows after the unit test.
- Built for moddwarf-new, modduox-new and modduo-new. **Not tested on a unit, not merged, not published.**
- 2026-12-04: the same patch adds `modgui:discussionURL` (the plugin's forum thread; João: every plugin, beta included). Rebuilt for
  the three platforms. Dwarf v1.14.0.3373, 128 frames, wired in series: both 0 xruns, DSP avg ~21% (empty board ~11%), 7 presets load,
  bypass OK, "See documentation" opens the online manual, "See discussion" links to the thread. João's listen check (Dwarf): mono
  and stereo OK. Same test on Duo X v1.14.0.3370 (DSP avg ~12%, empty board 6-7%) and Duo v1.14.0.3364 (~24%, empty board ~12%):
  0 xruns, 7 presets load, both buttons OK. Not published yet.

## 2026-12-09 — João (joao@mod.audio), MacBook — max-gen-zwabo: pin for COZMIC 1.0

- `max-gen-zwabo.mk` pins mod-audio/max-gen-plugins `85025a3` (main, was `32ca329`): COZMIC 1.0 (random speed,
  7 presets, port groups, forum and documentation links, GPL-3.0-or-later; manual on mod-audio/COZMICS Pages). The
  same pin carries MIRRORZz's licence change (GPL-3.0-or-later), metadata only; MIRRORZz is not republished now.
- COZMIC goes to the main store with `--bundles zwabo-cozmic.lv2`. Local build and Dwarf test of this pin: next.

## 2026-12-10 — João (joao@mod.audio), MacBook — max-gen-zwabo: pin e279c19 (GPL-3.0-only)

- Gianfranco (notes 2026-12-09): the Cycling '74 gen~ header grants "GPL Version 3" with no "or later", so COZMIC and
  MIRRORZz declare `GPL-3.0-only`. max-gen-plugins #14 (merged, `main` `e279c19`); the pin moves from `85025a3` to
  `e279c19`, metadata only. MIRRORZz's change reaches the store at its next publish.
- Local build (moddwarf-new) of `e279c19`: OK, TTL says GPL-3.0-only. Dwarf v1.14.0.3373, 128 frames, default board,
  wired in series (capture → COZMIC → Gain2x2): 7 presets load, add/remove ×6, control sweep, switches, worst case,
  bypass: 0 xruns. DSP avg ~19% (empty board 12.3%). GUI: 7 controls, no broken images. Duo X and Duo not retested
  (they passed `85025a3` on 2026-12-09; only the licence line changed).

## 2026-12-11 — João (Claude Code, joaomod Mac) — jtbassmidi: mod-audio fork + forum link
- Source → fork `mod-audio/JTBassMIDI` (created today; pin `c0b47b3` unchanged, identical to the fork's `main`).
- `01_forum-link.patch`: `modgui:discussionURL <https://forum.mod.audio/t/bass-synth-and-bass-midi-plugins/13596>`;
  sent to the author as jtemple967/JTBassMIDI#1. Drop the patch at the pin that includes it.
- Local builds OK (Dwarf, Duo X, Duo); patch applied, link in all three bundles.
- Dwarf (v1.14.0.3373), 128 frames, new board, in series: 0 new xruns over the whole test, DSP max 24.0% on add,
  13–17% otherwise; GUI OK; unit reports discussionURL. Duo X / Duo not retested (only a TTL line changed since 12-02).
- Beta (`"stable": false`); not published yet.

## 2026-12-15 — João, MacBook (Apple Silicon) — new recipe: hvcc-wow (WOW, Jacube)
- New package `plugins/package/hvcc-wow/hvcc-wow.mk`, a copy of `hvcc-freezer` for `plugins/BatteryNotIncluded-WOW` in
  `mod-audio/hvcc-plugins`, pinned to `c3fb0703ec9b75bf1c87f200aeb63ce6d7895d5e` (branch `joao/wow`). URI `urn:hvcc:WOW`,
  bundle `WOW.lv2`. Forum: https://forum.mod.audio/t/wow-wow-flutter/10604
- Local builds OK for moddwarf-new, modduox-new, modduo-new (`~/mod-workdir-logs/build-wow.sh`, same local-only hvcc
  0.12.1 and qemu workarounds as Freezer). 32 parameters, same order as the custom TTL (checked against the hvcc 0.12.1
  DPF output); one undeclared output parameter `test` from the patch, also in Jacube's own build.
- Licence ISC assumed like Freezer (João), Jacube to confirm before the publish.

## 2026-12-16 — João, MacBook (Apple Silicon) — hvcc-wow: unit tests on Dwarf, Duo X, Duo
- Local builds of `d0c0720` (pin `c3fb070`), 128 frames, default board, WOW in series through Gain2x2
  (`~/mod-workdir-logs/test-wow.sh`). On every unit: 32 controls, 8 port groups, 8 presets load, ISC, forum link,
  GUI renders (no broken images).
- Dwarf (v1.14.0.3373): 0 xruns in every step; DSP max 24.6% (Gain2x2 alone 11.7%). The unit held Jacube's 2023 build
  `/root/.lv2/hvcc-WOW.lv2` with the same URI, which mod-ui merged with ours (19 controls, 12 presets); removed with
  João's OK, then re-tested.
- Duo X (v1.14.0.3373): 0 xruns in every step; DSP max 12.6% (Gain2x2 alone 6.8%).
- Duo (v1.14.0.3364): 0 xruns while running (presets, 96-step control sweep, all at max, bypass); DSP max 32.0%
  (Gain2x2 alone 12.0%). **1 xrun on every add** of WOW (6/6; Gain2x2 0/6, Freezer 2 on the first add then 0).
  João: noted, not blocking.
- Beta (`"stable": false`); not published yet.

## 2026-12-23 — João (Claude Code, joaomod Mac) — srmourasilva-plugins: Hept7 Switch added (beta), mod-audio fork
- Hept7 Switch (Paulo Mateus, SrMouraSilva; Apache-2.0) was never in the store (shared through the MOD cloud builder,
  forum t/13716). João, 2026-12-23: new plugin, beta first; the Starless-touch "Edit scene" report in the thread is not
  blocking (Starless, not the official image).
- Source → fork `mod-audio/plugins-lv2` (created today). Pin `212147e` unchanged (`identical` to the fork's `main`).
  `hept7-switch.lv2` added to `_BUNDLES`. Gossiper and Tetr4 are unchanged (same pin, the patch only touches Hept7).
- `01_hept7-forum-link.patch` (from `mod-audio/plugins-lv2` `joao/hept7-forum-link` `ca1b2f7`, Paulo's 92e9918
  brought onto `main`): `modgui:discussionURL <https://forum.mod.audio/t/hept7-switch-plugin-in-mod-cloud-builder/13716>`,
  the link in the manual (cover, specs row; `manual.html` rebuilt), 1.0.37 → 1.0.39. Sent to the author as
  SrMouraSilva/plugins-lv2#17. Drop the patch at the pin that includes it.
- Local builds of `ca1b2f7` OK (Dwarf, Duo X, Duo); the Dwarf build from this recipe (`212147e` + patch) is
  byte-identical to the `ca1b2f7` bundle. Unit tests (`~/mod-workdir-logs/test-hept7.sh`), 128 frames, default board:
  Dwarf v1.14.0.3373, Duo X v1.14.0.3373, Duo v1.14.0.3364: install, 0.39, 8 CV out, 11 port groups, HTML manual served
  (md5 = bundle), discussionURL reported, 3 factory presets load (DIP grids and labels right), selectors exclusive,
  cycle button 1→7→1, Previous 1→7, bypass ×4, GUI with no broken images: 0 xruns on all three. João checked a
  footswitch on the Dwarf: the cycle button and Next act on the first press.
- Beta (`"stable": false`); not published yet.

## 2026-12-23 — João (Plugin Manager), MacBook: hvcc-arcade (Arcade, Jacube), new, target BETA

- Source: Jacube's `pd_mod.zip` (Drive, shared 2026-11-12), `arcade/bitcrusher13.pd` and his `hvcc-Arcade.lv2` TTL and
  modgui, added to `mod-audio/hvcc-plugins` branch `joao/arcade` (`3acb4d3`): 4 port groups (Rate, Stutter, Signal,
  Pitch), `modgui:discussionURL <https://forum.mod.audio/t/arcade-bitcrusher/10980>` (João), brand/maintainer Jacube,
  ISC licence as Freezer and WOW: **NOT CONFIRMED by Jacube** (João asked him, waiting; no publish before his answer).
- Recipe `hvcc-arcade` copied from `hvcc-wow`, pin `3acb4d3`. Local Dwarf build (`~/mod-workdir-logs/build-arcade.sh`,
  hvcc 0.12.1 from PyPI locally): OK; hvcc's generated TTL and the custom TTL have the same 18 ports (index, symbol).
- `publish-plugin hvcc-arcade.json --check`: PASSED, no errors, no warnings (bundle Arcade.lv2, `"stable": false`, BETA).
- MOD Dwarf v1.14.0.3373, 128 frames: Jacube's own `hvcc-Arcade.lv2` (2024, same URI `urn:hvcc:Arcade`, 0.0) uninstalled
  with João's OK (copy in `~/mod-workdir-logs/jacube-bundles-backup/`). Ours: loads as 0.0, brand Jacube, licence ISC,
  4 groups, forum link; bit/sample/parallel, pitch -24..+24 and off-when-0, filter/dry/wet, stutter in all 3 modes x 3
  orders, random repeats/speed, 16 repeats x4 at 50 ms, 3000 ms half, bypass and toggles: 0 xruns (DSP 15-16%, also
  while adding). GUI draws, power light on. No factory presets (soft for beta). Log:
  `~/mod-workdir-logs/test-arcade-dwarf-3acb4d3.txt`. Not yet: Duo X, Duo, João's listen check.
- Same test on MOD Duo X v1.14.0.3373 (Jacube's `hvcc-Arcade.lv2` there too, same URI: copied to
  `~/mod-workdir-logs/jacube-bundles-backup/`, then uninstalled) and MOD Duo v1.14.0.3364 (no Arcade before): 0 xruns
  in every step on both, also while adding (DSP Duo X ~9%, Duo 17-18%); GUI draws. Logs:
  `~/mod-workdir-logs/test-arcade-{duox,duo}-3acb4d3.txt`. Left: Jacube's licence answer, João's listen check.


## 2026-12-30 — João (Mac) — hvcc-wow: ready for beta
- Jacube confirmed ISC (2026-12-28, to João). João's listen check on the Dwarf: OK. mod-audio/hvcc-plugins#4 merged; pin → `b44c51c`
  (`main`), WOW's files identical to the tested `c3fb070`. Beta (`"stable": false`); not published yet.

## 2026-12-30 — João (Mac) — hvcc-arcade: ready for beta
- Jacube confirmed ISC (2026-12-28, to João). João's listen check on the Dwarf: OK. mod-audio/hvcc-plugins#6 merged; pin → `b44c51c`
  (`main`), Arcade's files identical to the tested `3acb4d3`. Beta (`"stable": false`); not published yet.
- Both recipes built from `b44c51c` for Dwarf, Duo X, Duo. hvcc builds are not byte-reproducible: the same source built twice gives a
  `.so` of the same size with some bytes changed, so an md5 can't be used to compare hvcc builds.

## 2026-12-30 — João (MacBook) — bolliedelayxt 1.0 prepared for the main store (not published)
- Recipe now builds from `mod-audio/bolliedelayxt.lv2` at Bollie's own `49c4885`, plus our changes: `01_main-store.patch`
  (port groups, 8 presets, forum link, online manual link, on/off switch drawing, Feedback fix after Ping Pong) and two
  pictures in `modgui/`. Same content as branch `joao/main-store` of the fork (`8c50948`).
- Built for duo, duox, dwarf: every file except the binary identical to that branch. Unit tests: 0 xruns on
  Dwarf (DSP max 16.4%), Duo X (9.3%) and Duo (20.3%); presets, Feedback fix, Trails and web interface OK.
- Numbered 1.0 for the main store (João); the unit tests ran on the same code numbered 0.2.

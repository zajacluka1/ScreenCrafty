# ScreenCrafty — Microsoft Store submission pack

**Listing language:** English (United States), en-US  
**Release stage:** First public submission  
**Current package version:** 1.0.0.0  
**Package target:** Windows Desktop, x64

This guide provides field-by-field content for Partner Center. Copy the text values only.

## 1. Package identity reference

| Partner Center field | Verified value |
|---|---|
| Product name | ScreenCrafty |
| Store product ID | 9NCQVJ83KCRW |
| Package identity name | LEBO.ScreenCrafty |
| Publisher subject | CN=4A853B3F-6814-4CED-A689-22A424068BB7 |
| Publisher display name | LEBO |
| Package version | 1.0.0.0 |
| Package default language | en-US |
| Device family | Windows.Desktop |
| Architecture | x64 |
| Minimum OS | 10.0.19041.0 (Windows 10 version 2004) |
| Manifest maximum tested OS | 10.0.26100.0 |

The identity and publisher values are from Packaging/Package.appxmanifest and Packaging/Set-StoreIdentity.ps1. Verify the Product identity page in Partner Center before uploading.

## 2. Properties

### Categories

- Primary category: Photo + video
- Subcategory: None
- Optional secondary category: Productivity
- Product type: App, not game

### Privacy policy and contact

A privacy policy is required for this Desktop Bridge package. Use PRIVACY-POLICY.md and enter its content directly in Partner Center or host it at a public URL. This repository is private; its GitHub file URL is not a suitable public privacy link.

ScreenCrafty processes the screen content selected by the user. A screenshot could contain personal information even though the app stores and edits it locally. If Partner Center asks whether the app accesses or processes information that may be personal, answer Yes and explain the local-only handling. If it asks whether the developer collects or receives users' screenshots, answer No: ScreenCrafty does not send captures to a developer-operated service.

**Website:** Leave blank unless a public ScreenCrafty website exists.

**Support contact:** This field is optional for a non-Xbox Windows app but recommended. If available, enter an active support email address or public support URL. Do not submit a placeholder. Microsoft does not provide app-specific support to customers.

### Product declarations

| Declaration | Recommended response | Explanation |
|---|---|---|
| Purchases outside Microsoft Store commerce | Yes / checked | ScreenCrafty has no purchases and does not use Microsoft Store commerce; Microsoft instructs apps that do not use Microsoft Commerce to check this declaration. |
| Tested to meet accessibility guidelines | No / unchecked for this release | Automated UI checks are not a substitute for full Narrator, Magnifier, high-contrast and assistive-technology validation. |
| Pen and ink support | No / unchecked | No dedicated Windows Ink workflow is advertised. |
| Generative AI | No / unchecked | No AI generation feature is included. |
| Game-only declarations | Not applicable | ScreenCrafty is a screenshot utility. |

Keep both default-on declarations checked: customers can install to alternate or removable drives, and Windows can include app data in automatic OneDrive backups. These are Partner Center defaults; uncheck them only if you deliberately want to restrict those behaviors.

### System requirements

- Minimum OS: Windows 10 version 2004, build 19041.
- Architecture: x64.
- Additional hardware requirements: none declared; leave blank.
- No dedicated camera, microphone, GPU, DirectX level or external device is needed.

Windows 11 x64 is listed as manually tested in the README. Windows 10 2004+ is the target-framework minimum but has not been manually verified across all configurations.

## 3. Store listing — en-US

### Product name

> ScreenCrafty

### Short description

> Turn screenshots into step-by-step visual guides with numbered markers, arrows, labels and local PNG export.

### Description

Required plain text field. Do not paste HTML, Markdown or URLs.

ScreenCrafty helps turn a screen capture into instructions someone else can follow. Capture the relevant area, window or full screen, then mark the order of actions directly on the image with numbered step markers.

Place step markers in sequence to make a workflow easier to scan. Add arrows and boxes to point out controls, label a step with text, blur a detail, or crop the image to remove unrelated content. Text annotations can be revisited and edited while the screenshot remains open. Undo and redo make it straightforward to adjust the explanation.

ScreenCrafty saves each capture as a PNG on your PC and keeps recent screenshots available from the home screen. A tray icon and configurable Print Screen shortcut make it easy to start another capture without leaving the task you are documenting. Copy the finished visual, save an edited version, or choose a sharing destination when you are ready.

No ScreenCrafty account or online workspace is required. The capture, annotations and exported image are handled locally. You choose the screenshot folder and decide whether to share a finished guide with another application.

Use ScreenCrafty to prepare support instructions, onboarding material, walkthroughs, bug reproduction steps and compact visual guides that make a sequence of actions clear.

### Product features

Add separately; each feature must be no more than 200 characters.

1. Capture a screen area, a window, or the main display.
2. Place numbered step markers in the order you click.
3. Explain actions with arrows, boxes and text labels.
4. Edit text annotations while the screenshot remains open.
5. Blur incidental details or crop to the relevant region.
6. Save visual guides as local PNG files and reopen recent work.

### What's new in this version

Leave blank for the first submission. Use this field for user-facing release notes on later updates.

### Keywords

Use up to seven unique relevant phrases:

> numbered screenshot steps, visual instructions, tutorial screenshots, annotated images, support guide, workflow documentation, screenshot markup

### Supplemental listing fields

| Field | Value |
|---|---|
| Short title | Leave blank; this is not an Xbox listing. |
| Sort title | Leave blank unless you need an alternate spelling for search. |
| Voice title | Leave blank; no Xbox listing. |
| Additional system requirements | Leave blank. |
| Additional license terms | Leave blank; the package carries the MIT license and third-party notices. |

**Copyright and trademark text:**

> Copyright © 2026 SnipCanvas contributors. ScreenCrafty source code and original artwork are licensed under the MIT License.

The publisher display name shown in the package identity is LEBO.

### Desktop screenshots

Upload four real PNG screenshots from the current product. At least one desktop screenshot is required; four are recommended. Each must be at least 1366 × 768 pixels and at most 50 MB. Up to 10 desktop screenshots are supported.

Suggested order and captions:

1. **ScreenCrafty home screen** — Show the capture entry points and the recent work area.
2. **Numbered step markers on a screenshot** — Show a short sequence marked with numbered circles in the order of the workflow.
3. **Arrows, labels and highlighted controls** — Show how a guide combines step numbers with text and directional callouts.
4. **Refining a visual guide** — Show the crop and blur tools used to keep an instruction focused.

Use a sample window or synthetic example with non-personal content. Make the numbered markers legible. Do not imply that the application records video or generates interactive tutorials. Avoid promotional overlays and keep the important interface in the upper two-thirds.

### Store logo images

Before creating the MSIX package, run assets/build-icons.ps1 on Windows. The script generates these manifest-referenced files in Packaging/Images:

- StoreLogo.png
- Square150x150Logo.png
- Square44x44Logo.png

Use the current ScreenCrafty branding if Partner Center asks for optional listing logos; follow the exact pixel dimensions requested in the portal.

Trailers and optional promotional art can be omitted for an initial listing unless genuine app footage is available.

## 4. Submission options

### Publishing behavior

For the initial release, select **Don't publish this submission until I select Publish now**. This creates a deliberate review point after certification. Once Microsoft returns the result and you have checked the public listing preview, choose Publish now.

Use automatic publication only if the product should go live immediately after it passes certification and the pricing/availability schedule is correct. To schedule a release date, choose Start publishing this submission on and set a date and time at least 24 hours in the future; Microsoft notes that certification or publishing delays can move actual availability later.

### Notes for certification

Paste into Partner Center's Notes for certification field:

Hello certification team,

Thank you for evaluating ScreenCrafty. This product is a local screenshot tool with a numbered-step annotation feature for making visual instructions. It has no account requirement, sign-in flow or online workspace.

Suggested test path:

1. Launch ScreenCrafty from the Start menu. The home screen offers area, window and full-screen capture.
2. Capture a safe test screen and open the preview or a recent screenshot.
3. In the editor, choose the Step tool and click several points on the image. Numbered markers should appear in the order they are placed.
4. Add an Arrow, Box or Text label to clarify one of the marked actions. Use Undo/Redo to revise the annotations.
5. Optionally use Crop or Blur, then Save or Copy the finished image.
6. Verify the resulting PNG in the configured local screenshot folder.

The numbered circles are annotations on a still image; ScreenCrafty is not a video recorder and does not track user activity. The tester does not need an account or internet access. Please use synthetic sample content rather than personal documents.

The global Print Screen shortcut can be changed in Settings. If it is unavailable on the test PC, capture can still be started from the app's home screen.

Sharing features are optional and hand the image to a destination explicitly selected by the user. No message is sent automatically.

Package details: x64 Windows Desktop, minimum OS version 10.0.19041.0.

Thank you.

### Restricted capability justification

The current package declares runFullTrust as its only restricted capability. If Partner Center requests an explanation, paste:

ScreenCrafty is built as a WPF Win32 desktop application and distributed as an MSIX Desktop Bridge package. The app is launched through Windows.FullTrustApplication. The manifest declares runFullTrust because a packaged full-trust desktop process requires this capability.

The capability supports the desktop functions that make ScreenCrafty useful: displaying its WPF editor and tray menu, registering a user-selected global capture shortcut, enumerating visible windows after the user chooses Window capture, capturing the selected window with Windows Graphics Capture, reading and writing screenshot PNGs in user-selected folders, and using the Windows clipboard when the user invokes Copy or the configured automatic-copy behavior.

The Step tool is an image-annotation feature. It places numbered markers on a screenshot and does not monitor which applications the user opens or what actions the user performs outside an explicitly requested capture. ScreenCrafty runs as the signed-in user without administrator elevation and does not install drivers or services. Captured content is processed locally; the app does not upload screenshots to a developer-operated service.

No other restricted capability appears in the current manifest.

### Submission notifications

The account owner receives status notifications automatically. Add Partner Center Developer or Manager users who should receive certification and publishing email for ScreenCrafty.

## 5. Submission checklist

- [ ] Match the reserved Store name and package publisher to Partner Center Product identity.
- [ ] Run assets/build-icons.ps1 on Windows so Packaging/Images exists before packaging.
- [ ] Upload the latest successful ScreenCrafty .msixupload artifact.
- [ ] Confirm package version, Windows.Desktop target and x64 architecture.
- [ ] Upload four real desktop PNG screenshots and captions.
- [ ] Enter PRIVACY-POLICY.md as the privacy policy text, or publish it on a public website.
- [ ] Consider adding a real, monitored support email or public support URL (recommended, but optional for a non-Xbox Windows app).
- [ ] Complete the IARC rating questionnaire according to the actual product.
- [ ] Preview the listing and confirm that numbered step markers are visible and accurately represented.
- [ ] Keep publication on hold until ready.

The repository is private. Do not use a private GitHub URL as a public policy, support or product website link.

## 6. Accuracy notes

The Step tool places numbered circles on a still screenshot. It does not record video, observe the user's workflow, or generate an interactive tutorial. The blur tool is an editing effect and is not guaranteed irreversible redaction.

## 7. Microsoft references

- Create an MSIX app submission: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/create-app-submission
- MSIX app properties: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/enter-app-properties
- Product declarations: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/product-declarations
- Store listing fields and limits: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/add-and-edit-store-listing-info
- Screenshot requirements: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/screenshots-and-images
- Submission options and certification notes: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/manage-submission-options
- Microsoft Store policies: https://learn.microsoft.com/en-us/windows/apps/publish/store-policies

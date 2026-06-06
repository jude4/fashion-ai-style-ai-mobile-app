# StyleAI Flutter UI/UX Development Guideline

StyleAI is an AI virtual try-on mobile app focused on fashion, beauty, professional imagery, and short AI-generated visual content. This document defines the frontend UI/UX direction and Flutter implementation guidelines for the mobile app.

The current scope is frontend guidance only. This is not an implementation plan for the full app yet.

## 1. App Design Direction

StyleAI should feel like a premium fashion-tech product: polished, visual, fast, and simple.

Use [DESIGN.md](DESIGN.md) as the visual source of truth. The active design language is `Aura Nouveau`: a dark, editorial, luxury fashion-tech system using glassmorphism, gold accents, deep purple atmospheric lighting, Playfair Display, and Plus Jakarta Sans.

### Visual Direction

- Premium fashion-tech aesthetic.
- Dark-first, modern, elegant mobile UI.
- Strong focus on user images, generated results, and AI templates.
- Minimal clutter and high visual clarity.
- Soft depth using glass layers, atmospheric blur, subtle glow, and refined gradients.
- Editorial typography paired with precise modern UI text.
- Rounded UI elements with a luxury feel, not a playful feel.
- High-quality imagery should carry most of the interface.

### Product Feel

The app should feel:

- Premium.
- Trustworthy.
- Fashion-forward.
- Simple to understand.
- Smooth and responsive.
- Mobile-first.

### Animation Direction

Use smooth, purposeful animations:

- Splash logo fade or scale.
- Onboarding page transitions.
- Card selection animations.
- Upload progress transitions.
- Shimmer loading for templates and gallery.
- Gold-thread progress animation for AI generation.
- Soft pulsing mesh-gradient animation for intelligence/loading states.
- Step-based generation animation.
- Result reveal animation.

Avoid excessive motion. Animations should support clarity, not distract from the result.

## 2. Recommended Flutter Project Structure

Use a feature-first structure with shared core utilities and reusable widgets.

```txt
lib/
  main.dart
  app.dart

  core/
    constants/
      app_constants.dart
      asset_paths.dart
      api_endpoints.dart
      storage_keys.dart

    theme/
      app_theme.dart
      app_colors.dart
      app_text_styles.dart
      app_spacing.dart
      app_radius.dart
      app_shadows.dart
      app_glass.dart
      app_gradients.dart

    routes/
      app_router.dart
      route_names.dart

    utils/
      validators.dart
      image_utils.dart
      formatters.dart
      permission_utils.dart

    services/
      api_client.dart
      auth_service.dart
      upload_service.dart
      template_service.dart
      generation_service.dart
      result_service.dart
      subscription_service.dart

    errors/
      app_exception.dart
      error_mapper.dart

  features/
    auth/
      screens/
        login_screen.dart
        register_screen.dart
      providers/
        auth_provider.dart
      models/
        user_model.dart

    onboarding/
      screens/
        splash_screen.dart
        onboarding_screen.dart
      widgets/
        onboarding_page.dart

    home/
      screens/
        home_screen.dart
      widgets/
        style_category_card.dart
        credit_badge.dart

    upload/
      screens/
        upload_photo_screen.dart
      widgets/
        upload_image_box.dart
        image_requirement_card.dart

    hairstyle/
      screens/
        hairstyle_studio_screen.dart

    outfit_try_on/
      screens/
        outfit_try_on_screen.dart

    headshot/
      screens/
        headshot_studio_screen.dart

    generation/
      screens/
        generation_loading_screen.dart
      providers/
        generation_provider.dart
      models/
        generation_job_model.dart
      widgets/
        loading_generation_widget.dart

    results/
      screens/
        result_screen.dart
        compare_styles_screen.dart
      widgets/
        result_image_card.dart
        before_after_slider.dart

    gallery/
      screens/
        user_gallery_screen.dart

    subscription/
      screens/
        subscription_screen.dart
      models/
        credit_package_model.dart

    settings/
      screens/
        settings_screen.dart

  shared/
    widgets/
      app_button.dart
      app_text_field.dart
      app_app_bar.dart
      app_scaffold.dart
      empty_state_widget.dart
      error_state_widget.dart
      loading_overlay.dart
      cached_image_view.dart
```

## 3. Design System

### Colors

Use the Aura Nouveau dark palette from [DESIGN.md](DESIGN.md). The default mode is dark.

```dart
class AppColors {
  static const Color background = Color(0xFF131313);
  static const Color surface = Color(0xFF131313);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color surfaceBright = Color(0xFF393939);

  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1B1B1B);
  static const Color surfaceContainer = Color(0xFF1F1F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353535);

  static const Color textPrimary = Color(0xFFE2E2E2);
  static const Color textSecondary = Color(0xFFC4C7C8);
  static const Color textMuted = Color(0xFF8E9192);

  static const Color primary = Color(0xFFFFFFFF);
  static const Color onPrimary = Color(0xFF2F3131);

  static const Color gold = Color(0xFFE9C349);
  static const Color goldContainer = Color(0xFFAF8D11);
  static const Color onGold = Color(0xFF3C2F00);

  static const Color deepPurpleGlow = Color(0xFF2E0854);
  static const Color purpleAccent = Color(0xFF8247B9);

  static const Color outline = Color(0xFF8E9192);
  static const Color outlineVariant = Color(0xFF444748);

  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
}
```

Recommended use:

- Background: dark surface, usually `#131313`; use true black only for full-bleed cinematic areas when needed.
- Primary text and icons: white or near-white.
- Gold accents: reserve for hero actions, credit indicators, premium states, and CTA borders.
- Deep purple: use for atmospheric AI depth, active states, and mesh glows.
- Glass layers: use white overlays at low opacity, typically 5-12%.
- Borders: use subtle hairline borders, preferably white at low opacity or a top-left-to-bottom-right gradient.
- Error colors: use only for true failures and destructive states.

### Typography

Use the typography pairing from [DESIGN.md](DESIGN.md):

- `Playfair Display` for display and headline text.
- `Plus Jakarta Sans` for UI labels, body text, buttons, forms, and metadata.

Typography scale:

```txt
Display LG:        Playfair Display / 42 / 48 / 700
Headline LG:       Playfair Display / 32 / 40 / 600
Headline LG Mobile:Playfair Display / 28 / 36 / 600
Title MD:          Plus Jakarta Sans / 20 / 28 / 600
Body LG:           Plus Jakarta Sans / 16 / 24 / 400
Body SM:           Plus Jakarta Sans / 14 / 20 / 400
Label Caps:        Plus Jakarta Sans / 12 / 16 / 700 / 0.1em
```

Guidelines:

- Use Playfair Display only where the product should feel editorial: onboarding, hero titles, result moments, and premium screens.
- Use Plus Jakarta Sans for most functional UI.
- Use large typography only for onboarding, empty states, and major screen headers.
- Keep studio and gallery screens compact and image-focused.
- Use clear hierarchy between title, description, and metadata.
- Avoid long paragraphs in the UI.

### Spacing

Use the spacing scale from [DESIGN.md](DESIGN.md). The base unit is 4px, with generous mobile margins.

```txt
Base unit:     4
Mobile margin: 24
Mobile gutter: 16
Stack SM:      8
Stack MD:      16
Stack LG:      32
Section gap:   48
```

Guidelines:

- Use 24px horizontal page margins on mobile.
- Use 8px for tightly related metadata.
- Use 16px for related block elements.
- Use 32px for major content groups.
- Use 48px for distinct sections or conceptual breaks.

### Border Radius

```txt
Small:       4
Default:     8
Medium:      12
Large:       16
Extra Large: 24
2XL:         24
3XL:         32
Full:        999
```

Suggested usage:

- Buttons and chips: 12.
- Standard cards: 24.
- Hero cards and large image containers: 24-32.
- Text fields: 12-16.
- Bottom sheets: 24 top radius.

### Elevation and Depth

Depth should come from glassmorphism and atmospheric lighting rather than heavy drop shadows.

Layering model:

```txt
Base layer:         Dark background
Atmospheric layer: Deep purple glow at low opacity behind key content
Glass layer:       White overlay at 5-12% opacity with blur
Border layer:      1px low-opacity white or gradient hairline
Glow layer:        Gold or purple glow for primary/premium elements
```

Flutter implementation notes:

- Use `BackdropFilter` for glass containers where performance allows.
- Keep blur between 20 and 40 for major glass panels.
- Use low-opacity fills so glass surfaces do not become flat gray cards.
- Avoid large conventional shadows on dark surfaces.
- Test glass readability over real uploaded/generated images.

### Buttons

Button variants:

- Primary button.
- Secondary button.
- Outline button.
- Ghost/text button.
- Icon button.
- Destructive button.
- Gold outlined button.
- Glass button.

Button rules:

- Primary mobile CTAs should usually be full-width.
- Minimum button height should be 52.
- Disabled buttons must be visually distinct.
- Loading buttons must prevent duplicate taps.
- Generation buttons must show credit cost before the user starts.
- Primary generation actions should use gold accents.
- Gold-outlined buttons should use a 1.5px gold border with white or gold text.
- Pressed states may fill with a subtle gold gradient.
- Avoid flat, generic bright buttons that break the dark luxury system.

Example labels:

```txt
Generate - 8 credits
Upload Selfie
Choose Outfit Image
Try This Style
Save to Gallery
Download
Share
Compare
Retry
```

### Cards

Use cards for:

- AI templates.
- Style categories.
- Generated results.
- Credit packages.
- Upload previews.

Cards should include:

- Image or icon.
- Title.
- Short supporting text.
- Credit cost if relevant.
- Selected state if selectable.
- Locked or premium badge if needed.

Avoid overcrowding cards with long descriptions.

Preferred card style:

- Glassmorphic background using low-opacity white fill.
- 20-40px backdrop blur.
- 1px hairline border.
- 24px corner radius for most content cards.
- Subtle gold or purple glow only for selected, premium, or AI-active cards.

### Input Fields

Input states:

- Default.
- Focused.
- Filled.
- Error.
- Disabled.

Fields needed:

- Email.
- Password.
- Name.
- Promo code.
- Support/contact fields if added later.

Input guidelines:

- Prefer premium dark input fields with minimal fills.
- Use a bottom border or subtle glass container treatment.
- Focus state should glow purple.
- Keep labels clear.
- Use `label-caps` for compact field labels where appropriate.
- Validate inline.
- Use password visibility toggles.
- Show helpful errors, not technical backend messages.

### Image Upload Components

Upload components must show:

- Accepted image type.
- Clear face requirement.
- Lighting requirement.
- Single-person requirement.
- Minimum quality expectation.
- Current upload status.

Upload states:

- Empty.
- Picking.
- Preview.
- Uploading.
- Uploaded.
- Invalid image.
- Upload failed.

### Loading States

Use contextual loading:

- Shimmer template cards.
- Upload progress bar.
- Generation loading screen.
- Skeleton gallery grid.
- Button-level loading indicators.
- Gold-thread generation progress.
- Pulsing purple mesh background for AI processing states.

Avoid relying only on generic circular spinners.

### Empty States

Empty states should explain the missing content and give one obvious next action.

Example:

```txt
No generated looks yet
Create your first AI look to start your gallery.
[Start Creating]
```

### Error States

Errors should explain what happened and what the user can do next.

Example:

```txt
Upload failed
We could not upload this image. Check your connection and try again.
[Retry]
```

Example:

```txt
Generation failed
Something went wrong while creating your result. Your credits were not charged.
[Try Again]
```

## 4. Main App Screens

### Splash Screen

Purpose:

- Show brand identity.
- Check auth state.
- Check onboarding completion.
- Route user to the correct first screen.

Elements:

- StyleAI logo.
- Subtle fade, shimmer, or scale animation.
- Dark cinematic background.
- Optional soft purple atmospheric glow.

Navigation:

```txt
Splash -> Onboarding
Splash -> Login
Splash -> Home
```

### Onboarding Screens

Purpose:

- Explain the app value quickly.
- Build trust before upload.
- Introduce main features.

Suggested pages:

1. Try new hairstyles instantly.
2. Create outfit looks from clothing photos.
3. Generate professional headshots and event styles.

Each page should include:

- Strong visual preview.
- Editorial Playfair Display headline.
- Short title.
- One-line description.
- Continue button.
- Skip option.

### Login/Register

Purpose:

- Authenticate users.
- Enable saved gallery and credits.

Elements:

- Email field.
- Password field.
- Continue button.
- Register/login toggle.
- Forgot password link.
- Social auth placeholders if planned.

UX rules:

- Keep forms short.
- Validate inline.
- Avoid unnecessary required fields.
- Keep error messages plain.

### Home Dashboard

Purpose:

- Main feature hub.

Sections:

- Header with greeting and credit badge.
- Primary upload or continue card.
- Feature categories.
- Recent generations.
- Suggested templates.
- Subtle glass surfaces over the dark background.

Feature cards:

- AI Hairstyles.
- Outfit Try-On.
- Professional Headshots.
- Event Looks.
- AI Videos.

### Upload Photo Screen

Purpose:

- Collect the user's base image.

Elements:

- Upload image box.
- Photo requirements.
- Good/bad image guidance.
- Continue button.

Photo requirements:

- Face clearly visible.
- Good lighting.
- No heavy filters.
- No sunglasses.
- Single person in frame.
- Front-facing or slightly angled.
- High resolution.

### AI Hairstyle Studio

Purpose:

- Let users choose hairstyle templates and generate previews.

Elements:

- User photo preview.
- Hairstyle category tabs.
- Template grid.
- Selected template panel.
- Credit cost.
- Generate button.

Categories:

- Short.
- Medium.
- Long.
- Curly.
- Straight.
- Blonde.
- Brunette.
- Event.
- Trend.

### Outfit Try-On Screen

Purpose:

- Upload clothing image and generate an outfit preview.

Elements:

- User photo preview.
- Clothing image upload box.
- Clothing requirements.
- Optional style category.
- Generate button with credit cost.

Clothing requirements:

- Clear clothing photo.
- Flat lay or model image.
- Minimal background.
- Full garment visible.

### Professional Headshot Studio

Purpose:

- Generate polished professional portraits.

Elements:

- User photo preview.
- Headshot style templates.
- Background options.
- Outfit tone selector.
- Credit cost.
- Generate button.

Template examples:

- Corporate.
- Creative.
- LinkedIn.
- Studio.
- Minimal.
- Executive.

### AI Generation Loading Screen

Purpose:

- Keep the user informed while the AI job runs.

Elements:

- Animated preview area.
- Current generation status.
- Estimated time if available.
- Rotating status messages.
- Gold-thread progress indicator or pulsing purple mesh.
- Cancel or back behavior if supported.

Status messages:

```txt
Preparing your photo
Applying selected style
Enhancing details
Finalizing your result
```

UX rules:

- Do not show fake exact progress unless the backend provides it.
- Prefer step-based progress or elegant indeterminate animation.
- Make it clear that generation is still active.

### Result Screen

Purpose:

- Show the final generated image and key actions.

Elements:

- Generated image.
- Before/after toggle.
- Save button.
- Download button.
- Share button.
- Compare button.
- Generate variation button.
- Retry button if failed.

### Compare Styles Screen

Purpose:

- Compare original and generated images.

Options:

- Before/after slider.
- Side-by-side comparison.
- Grid of variations.

Must support:

- Save selected image.
- Share selected image.
- Zoom if feasible.

### User Gallery

Purpose:

- Store generated results.

Elements:

- Grid of generated images.
- Filter by result type.
- Empty state.
- Detail preview.
- Download, share, and delete actions.

Filters:

- Hairstyles.
- Outfits.
- Headshots.
- Event Looks.
- Videos.

### Subscription/Credits Screen

Purpose:

- Let users buy credits or manage their plan.

Elements:

- Current credit balance.
- Credit packages.
- Subscription plans.
- Feature comparison.
- Purchase CTA.
- Restore purchases button.

UX rules:

- Show how many generations each package roughly supports.
- Be transparent about credit usage.
- Explain when credits are charged.

### Settings Screen

Purpose:

- Manage account and app preferences.

Sections:

- Profile.
- Subscription.
- Credits.
- Notifications.
- Privacy.
- Terms.
- Help/support.
- Logout.
- Delete account.

## 5. User Flow

### First-Time User Flow

```txt
Splash
-> Onboarding
-> Register/Login
-> Home Dashboard
-> Upload Photo
-> Choose Feature
-> Select Template or Upload Clothing
-> Review Credit Cost
-> Generate
-> Generation Loading
-> Result
-> Save / Download / Share / Compare
-> Gallery
```

### Returning User Flow

```txt
Splash
-> Home Dashboard
-> Select Feature
-> Use Existing Photo or Upload New Photo
-> Select Template
-> Generate
-> Result
```

### Failed Generation Flow

```txt
Generation Loading
-> Error State
-> Retry
-> Change Image or Template
-> Generate Again
```

### Low Credits Flow

```txt
Generate Button
-> Insufficient Credits Dialog
-> Subscription/Credits Screen
-> Purchase Credits
-> Return to Studio
```

## 6. UI Component Guidelines

### AppButton

Reusable button for all major actions.

Variants:

```txt
primary
secondary
outline
ghost
danger
```

Example API:

```dart
AppButton(
  label: 'Generate - 8 credits',
  onPressed: () {},
  isLoading: false,
  isDisabled: false,
  icon: Icons.auto_awesome,
  variant: AppButtonVariant.primary,
)
```

Guidelines:

- Full-width for primary mobile CTAs.
- Minimum height: 52.
- Loading state should prevent double taps.
- Disabled state should be visually clear.

### AppTextField

Reusable input field.

Example API:

```dart
AppTextField(
  label: 'Email',
  hintText: 'Enter your email',
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  errorText: null,
)
```

Guidelines:

- Support password visibility toggle.
- Support validation.
- Support prefix and suffix icons.
- Keep error text short.

### StyleCategoryCard

Used on the home dashboard.

Content:

- Feature icon or image.
- Title.
- Short description.
- Optional badge.

Examples:

```txt
AI Hairstyles
Outfit Try-On
Headshots
Event Looks
AI Videos
```

### TemplateCard

Used for AI styles and templates.

States:

- Default.
- Selected.
- Locked.
- Loading.

Content:

- Template image.
- Template name.
- Credit cost.
- Optional premium badge.

### UploadImageBox

Used for user photo and clothing upload.

States:

- Empty.
- Preview.
- Uploading.
- Error.

Actions:

- Pick from gallery.
- Take photo.
- Replace image.
- Remove image.

### CreditBadge

Shows user credit balance.

Example:

```txt
24 credits
```

Should appear:

- Home header.
- Studio screens.
- Subscription screen.
- Before generation.

### ResultImageCard

Used in gallery and result lists.

Content:

- Generated image.
- Type label.
- Created date.
- Quick actions.

Actions:

- View.
- Save.
- Share.
- Delete.

### BeforeAfterSlider

Used to compare original and generated result.

Features:

- Drag handle.
- Original label.
- Result label.
- Smooth gesture handling.
- Image zoom support if possible.

### LoadingGenerationWidget

Used during AI processing.

Content:

- Animated visual.
- Current status.
- Estimated time.
- Optional progress step.

Avoid:

- Static spinner-only screens.
- Unclear waiting states.

### EmptyStateWidget

Reusable empty state.

Example API:

```dart
EmptyStateWidget(
  title: 'No results yet',
  message: 'Create your first AI look to start your gallery.',
  buttonLabel: 'Start Creating',
  onPressed: () {},
)
```

## 7. State Management Recommendation

Use Riverpod.

Riverpod is a good fit because StyleAI will have:

- Auth state.
- User profile state.
- Credit balance.
- Uploaded image state.
- Template fetching.
- Generation job polling.
- Result gallery.
- Subscription state.

Recommended packages:

```yaml
dependencies:
  flutter_riverpod:
  dio:
  go_router:
  cached_network_image:
  image_picker:
  permission_handler:

dev_dependencies:
  freezed:
  json_serializable:
  build_runner:
```

Suggested provider types:

```txt
NotifierProvider / StateNotifierProvider:
- Auth state
- Upload state
- Generation flow state

FutureProvider:
- Fetch templates
- Fetch gallery
- Fetch subscription plans

StreamProvider or polling Notifier:
- Generation job status
```

Recommended providers:

```txt
authProvider
userProvider
creditBalanceProvider
templateProvider
uploadPhotoProvider
generationProvider
galleryProvider
subscriptionProvider
```

## 8. API Integration Placeholders

Assume the backend will be a Laravel API.

### ApiClient

Responsibilities:

```txt
Base URL
Auth token
Headers
Error handling
Dio instance
Request logging in debug mode
```

### AuthService

Responsibilities:

```txt
login
register
logout
refreshToken
getCurrentUser
forgotPassword
deleteAccount
```

### UploadService

Responsibilities:

```txt
uploadUserPhoto
uploadClothingImage
deleteUploadedImage
validateUploadResponse
```

### TemplateService

Responsibilities:

```txt
fetchHairstyleTemplates
fetchOutfitTemplates
fetchHeadshotTemplates
fetchEventLookTemplates
fetchVideoTemplates
```

### GenerationService

Responsibilities:

```txt
createGenerationJob
checkGenerationStatus
cancelGenerationJob
retryGenerationJob
```

### ResultService

Responsibilities:

```txt
fetchResults
fetchResultById
saveResult
deleteResult
downloadResult
shareResult
```

### SubscriptionService

Responsibilities:

```txt
fetchCreditBalance
fetchCreditPackages
purchaseCredits
fetchSubscriptionPlans
manageSubscription
restorePurchases
```

### Suggested Laravel API Endpoints

```txt
POST   /api/auth/login
POST   /api/auth/register
POST   /api/auth/logout
GET    /api/user

POST   /api/uploads/photo
POST   /api/uploads/clothing

GET    /api/templates
GET    /api/templates/hairstyles
GET    /api/templates/headshots
GET    /api/templates/event-looks

POST   /api/generations
GET    /api/generations/{id}
POST   /api/generations/{id}/retry
DELETE /api/generations/{id}

GET    /api/results
GET    /api/results/{id}
DELETE /api/results/{id}

GET    /api/credits
GET    /api/subscriptions/plans
POST   /api/credits/purchase
```

## 9. UX Rules

### Upload UX

- Keep the upload process simple.
- Show clear image requirements before upload.
- Use visual examples where possible.
- Allow users to replace images easily.
- Show upload progress.
- Validate image type and size before upload.
- Avoid asking users to make too many decisions before they see value.

### Generation UX

- Always show credit cost before generation.
- Disable generate button until required inputs are complete.
- Show what is being generated.
- Show progress while AI is generating.
- Allow retry after failure.
- Do not charge credits for failed backend jobs unless the business rule explicitly says otherwise.
- If credits are charged, explain that clearly before generation.

### Results UX

- Make the generated image the hero of the result screen.
- Keep save, compare, download, and share actions easy to find.
- Allow users to retry failed generations.
- Allow users to create variations from a successful result.
- Keep the gallery easy to scan.
- Allow users to delete unwanted results.

### Navigation UX

- Do not allow confusing navigation.
- Studio screens should always have a clear path back to Home.
- Generation loading should return to the correct result or studio state.
- Do not bury credits or subscription details.
- Avoid deep navigation stacks for the core creation flow.

Recommended bottom navigation:

```txt
Home
Create
Gallery
Credits
Settings
```

## 10. Naming Conventions

### Files

Use snake_case.

```txt
upload_photo_screen.dart
template_card.dart
generation_service.dart
credit_balance_provider.dart
```

### Classes

Use PascalCase.

```dart
UploadPhotoScreen
TemplateCard
GenerationService
CreditBalanceProvider
```

### Variables and Methods

Use camelCase.

```dart
selectedTemplate
uploadUserPhoto()
fetchCreditBalance()
```

### Models

Suffix model classes with `Model`.

```dart
UserModel
TemplateModel
GenerationJobModel
ResultModel
CreditPackageModel
```

### Services

Suffix service classes with `Service`.

```dart
AuthService
UploadService
TemplateService
GenerationService
SubscriptionService
```

### Providers

Suffix provider variables with `Provider`.

```dart
authProvider
templateProvider
generationProvider
galleryProvider
subscriptionProvider
```

## 11. Recommended Implementation Order

1. Build theme, constants, routing, and shared components.
2. Build Splash, Onboarding, Auth, and Home screens.
3. Build Upload Photo flow.
4. Build template browsing screens.
5. Build AI generation loading flow with placeholder or mock state.
6. Build Result and Compare screens.
7. Build Gallery.
8. Add Credits/Subscription screen.
9. Connect Laravel API services.
10. Add polish: animations, transitions, skeleton loaders, and error handling.

## 12. Product Principle

StyleAI should make advanced AI generation feel simple. The user should not need to understand the technology behind the app. They should only need to upload a good photo, choose a style, understand the credit cost, and receive a polished result they can save or share.

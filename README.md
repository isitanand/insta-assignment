# Instagram Feed Flutter Clone

A highly polished, production-quality Flutter project replicating the Instagram Home Feed.

## Features

- **High-Fidelity UI**: Pixel-level attention to spacing, colors, and layout replicating the Instagram experience.
- **Infinite Scrolling Pagination**: Smooth, jank-free feed that pre-fetches the next set of posts seamlessly.
- **State Management**: Built with Provider to efficiently handle likes, saves, and pagination state.
- **Image Carousel**: Swipeable multi-image posts with an animated dot indicator.
- **Pinch-to-Zoom**: Images scale natively with an interactive viewer above the feed layer and animate back when released.
- **Story Bar**: Horizontal scrolling mock story avatars with gradient borders.
- **Shimmer Loading**: Instagram-like skeleton loaders during initial and pagination data fetches.

## Architecture & State Management 

This project uses a clean separation of concerns and `Provider` for state management:

- **Models**: `PostModel` defines the data structure with copy methods for immutability.
- **Repositories**: `PostRepository` simulates backend behaviour, adding network latency and paginating mock data gracefully.
- **Providers**: `FeedProvider` acts as the single source of truth for the feed: managing loading states, fetching data, appending to the infinite list, and handling synchronous UI feedback (local state toggles for likes & saves).
- **Services**: `PaginationController` is an abstraction around a `ScrollController` used to trigger pre-fetches when close to the bottom.
- **Presentation**: Small, single-responsibility widgets (`PostCard`, `ImageCarousel`, `StoryAvatar`, etc.) that listen to specific parts of the state or react cleanly to user input.

## Getting Started

### Prerequisites

- Flutter SDK (latest stable recommended)

### Instructions to Run

1. Clone or download this project.
2. Navigate to the project root:
   ```bash
   cd instagram_feed
   ```
3. Get the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run
   ```

## Packages Used

- `provider`: For scalable and predictable state management.
- `cached_network_image`: For robust image loading with caching.
- `shimmer`: To create the skeleton loading UI.
- `cupertino_icons`: For familiar iOS-style iconography.

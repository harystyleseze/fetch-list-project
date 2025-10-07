
# Fetch List Project

A simple React application built with Vite that fetches data from a public API and displays it in a reusable list component.

---

## Table of Contents

- [Features](#features)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Running the App](#running-the-app)
- [Docker](#docker)
- [Project Structure](#project-structure)
- [How It Works](#how-it-works)
- [Reusable Components](#reusable-components)
- [Handling Edge Cases](#handling-edge-cases)
- [Technologies Used](#technologies-used)
- [Possible Improvements](#possible-improvements)
- [Contributing](#contributing)
- [License](#license)
- [Contact](#contact)

---


## Features

- Fetches data from a public API (e.g., Rick and Morty)
- Shows loading state while fetching
- Handles errors gracefully (shows error message if fetch fails)
- Displays items in a list once data arrives
- Reusable `ListComponent` that takes any array of items and a custom render function
- Uses semantic HTML (`<ul>`, `<li>`) for accessibility

---

## Getting Started

### Prerequisites

You’ll need:

- Node.js (v14 or newer recommended)
- npm (comes with Node)
- A code editor (VS Code, WebStorm, etc.)
- Internet connection to fetch remote API data

### Installation

1. **Clone the repository:**
  ```bash
  git clone https://github.com/harystyleseze/fetch-list-project.git
  ```
2. **Navigate to the project directory:**
  ```bash
  cd fetch-list-project
  ```
3. **Install dependencies:**
  ```bash
  npm install
  ```

### Running the App Locally

Start the Vite development server:
```bash
npm run dev
```
Open your browser to `http://localhost:5173` (or the URL Vite provides) to view the app.

---

## Docker

This project can be run in Docker containers for both development and production.

### Using Docker Compose

**For production:**
```bash
docker-compose up app
```
Access the application at http://localhost:8080

**For development with hot-reload:**
```bash
docker-compose up dev
```
Access the development server at http://localhost:5173

### Using Docker directly

```bash
# Build the image
docker build -t fetch-list-project .

# Run the container
docker run -p 8080:80 fetch-list-project
```

For more details, see [DOCKER.md](DOCKER.md).

---

## Project Structure

```
fetch-list-project/
├── public/
│   └── vite.svg
├── src/
│   ├── App.jsx             # Root component
│   ├── CharacterList.jsx   # Component that fetches data
│   ├── ListComponent.jsx   # Reusable list component
│   ├── main.jsx            # Entry point for React + Vite
│   ├── App.css             # App styles
│   ├── index.css           # Global styles
└── ...
├── package.json
├── vite.config.js
├── README.md
```

---

## How It Works

1. **App.jsx** renders the top-level layout and includes the `CharacterList` component.
2. **CharacterList.jsx**:
   - Initializes state: `characters`, `loading`, `error` using React hooks.
   - Uses `useEffect` to fetch data from a public API when the component mounts.
   - Updates state based on fetch result (success or failure).
   - Renders:
     - A loading message while waiting.
     - An error message if fetch fails.
     - The `ListComponent` with data passed in when fetch succeeds.
3. **ListComponent.jsx** is reusable: it receives any array of items and a `renderItem` function prop to render each item, making it flexible for different data types.

---

---


## Reusable Components

### ListComponent

Props:
- `items`: array of items to render
- `renderItem`: function to render a single item

**Example usage in `CharacterList`:**
```jsx
<ListComponent
  items={characters}
  renderItem={character => (
    <li key={character.id}>
      <strong>{character.name}</strong> — {character.status}
    </li>
  )}
/>
```

---

---


## Handling Edge Cases

The app handles several scenarios:

- **Loading:** Shows a message while fetching data.
- **Error:** Displays an error message if the fetch fails (network issue, bad URL, etc.).
- **Empty list:** If fetch succeeds but returns no items, displays a message like *“No items found.”*

You can extend this to handle more cases, such as retrying on failure or showing placeholders.

---

## Technologies Used

- [React](https://reactjs.org/) (Functional Components, Hooks)
- [Vite](https://vitejs.dev/) for fast dev server and build
- Fetch API for HTTP requests
- JavaScript
- Semantic HTML for accessibility
- Docker & Docker Compose for containerization

---

## Possible Improvements

Some ideas to enhance the project:

- Add CSS styling or use a UI library for a better look
- Show images or more data fields in list items (if available from API)
- Add filtering (e.g., by status, name) or a search bar
- Implement pagination for large datasets
- Add unit tests (e.g., with Jest + React Testing Library)
- Make `ListComponent` more configurable (custom wrapper tags, class names, etc.)

---

## Contributing

Want to help improve this project? Awesome!

1. Fork the repository
2. Create a new branch (`git checkout -b feature/my-feature`)
3. Make your changes
4. Commit and push (`git commit -m "Add feature"`)
5. Open a Pull Request

For major changes, please open an issue first to discuss your ideas.

---

## License

This project is licensed under the MIT License.

---


## Contact

Project Link: [https://github.com/harystyleseze/fetch-list-project](https://github.com/harystyleseze/fetch-list-project)

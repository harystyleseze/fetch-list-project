import { useState, useEffect } from 'react';
import ListComponent from './ListComponent';

function CharacterList() {
  const [characters, setCharacters] = useState([]);      // holds the fetched data
  const [loading, setLoading] = useState(true);          // true while fetching
  const [error, setError] = useState(null);              // holds any error

  useEffect(() => {
    // This function runs after the component is added to the screen
    fetch('https://rickandmortyapi.com/api/character')
      .then(response => {
        if (!response.ok) {
          throw new Error('Failed to fetch');
        }
        return response.json();
      })
      .then(data => {
        setCharacters(data.results);  // set the data into state
        setLoading(false);
      })
      .catch(error => {
        setError(error.message);
        setLoading(false);
      });
  }, []); // empty dependency array → runs only once when component mounts

  if (loading) return <p>Loading characters...</p>;
  if (error) return <p>Error: {error}</p>;
  if (characters.length === 0) return <p>No characters found.</p>;

  return (
    <ListComponent 
      items={characters}
      renderItem={(character) => (
        <li key={character.id}>
          <strong>{character.name}</strong> - {character.status}
        </li>
      )}
    />
  );
}

export default CharacterList;

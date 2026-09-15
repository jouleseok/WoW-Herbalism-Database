import { useState } from 'react';
import { IoIosArrowForward } from 'react-icons/io';

function HerbForm() {
  // state management
  const [herb, setHerb] = useState("");
  const [results, setResults] = useState(null);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState(null);

  // triggers when input changes
  function handleChange(e) {
    setHerb(e.target.value);
  }

  async function handleSubmit(e) {
    e.preventDefault();
    if (!herb.trim()) return; //prevent empty searches

    setIsLoading(true);
    setError(null);
    
    try {
      const response = await fetch(`/api/herb?name=${encodeURIComponent(herb)}`);

      if (!response.ok) {
        throw new Error('Response status was not ok');
      }

      const data = await response.json();
      console.log(data);
      setResults(data.result); // store response array in state

    } catch (error) {
      console.error("GET request failed:", error);
      setError(error.message);
      setResults(null);
    } finally {
      setIsLoading(false);
    }
  }

  return (
    <>
    <form onSubmit={handleSubmit}>
      <label>Herb name: &nbsp;
        <input
          type="text" 
          value={herb}
          onChange={handleChange}
        />
      </label>
      <button type="submit" 
              disabled={isLoading}
              style = {{marginLeft: '5px', display: 'inline-flex', alignItems: 'center'}} >
        Search 
        <IoIosArrowForward />
      </button>
      {/* <p>Current value: {herb}</p> */}
    </form>

    {/* Conditional Rendering Blocks */}
      {error && <p style={{ color: 'red' }}>Error: {error}</p>}
      
      {isLoading && <p>Loading results...</p>}

      {/* Results List */}
      {!isLoading && !error && results && (
        <div>
          {results.length > 0 ? (
            <ul style={{ listStyleType: 'none', padding: 0 }}>
              {results.map((item) => (
                <li key={item.id} style={{ borderBottom: '1px solid #ccc', padding: '10px 0' }}>
                  <h3>{item.name}</h3>
                  <p>Skill required: {item.skill}</p>
                </li>
              ))}
            </ul>
          ) : (
            // Only show "No results found" if a search has been executed and returned empty
            results !== null && <p>No results found.</p>
          )}
        </div>
      )}
      </>

  );
}

export default HerbForm;
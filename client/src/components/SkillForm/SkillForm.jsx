import { useState } from 'react';
import { IoIosArrowForward } from 'react-icons/io';

const cellStyle = { borderBottom: '1px solid #ccc', padding: '8px 12px', textAlign: 'left' };

function SkillForm() {
  // state management
  const [skill, setSkill] = useState("");
  const [results, setResults] = useState(null);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState(null);

  // triggers when input changes
  function handleChange(e) {
    setSkill(e.target.value);
  }

  async function handleSubmit(e) {
    e.preventDefault();
    if (!skill.trim()) return; //prevent empty searches

    setIsLoading(true);
    setError(null);

    try {
      const response = await fetch(`/api/skill?skill=${encodeURIComponent(skill)}`);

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
      <label>Current skill: &nbsp;
        <input
          type="number"
          min="0"
          step="1"
          value={skill}
          onChange={handleChange}
        />
      </label>
      <button type="submit"
              disabled={isLoading}
              style = {{marginLeft: '5px', display: 'inline-flex', alignItems: 'center'}} >
        Search
        <IoIosArrowForward />
      </button>
    </form>

    {/* Conditional Rendering Blocks */}
      {error && <p style={{ color: 'red' }}>Error: {error}</p>}

      {isLoading && <p>Loading results...</p>}

    {/* Results Table */}
      {!isLoading && !error && results && (
        <div style={{ overflowX: 'auto' }}>
          {results.length > 0 ? (
            <table style={{ width: '100%', borderCollapse: 'collapse', marginTop: '10px' }}>
              <thead>
                <tr>
                  <th style={cellStyle}>Name</th>
                  <th style={cellStyle}>Node</th>
                  <th style={cellStyle}>Skill required</th>
                </tr>
              </thead>
              <tbody>
                {results.map((item) => (
                  // a node can yield several reagents, so key on node + name
                  <tr key={`${item.node}-${item.name}`}>
                    <td style={cellStyle}><b>{item.name}</b></td>
                    <td style={cellStyle}>{item.node}</td>
                    <td style={cellStyle}>{item.skill}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          ) : (
            // Only show "No results found" if a search has been executed and returned empty
            results !== null && <p>No results found.</p>
          )}
        </div>
      )}
      </>

  );
}

export default SkillForm;

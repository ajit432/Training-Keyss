function App(){
  alert (sum());
  return(
    <div>
      <h1>This is the 1st Component</h1>
      <div>
      <h2>I. What is a React Component?</h2>
      <ul>
        <li>A React component is a reusable, self-contained piece of user interface (UI).</li>
        <li>In ReactJS, all code is written inside components.</li>
        <li>It is fundamentally a JavaScript function that returns JSX/HTML.</li>
        <li>
          Components serve as the building blocks for creating complex web
          applications, allowing developers to break down the UI into manageable
          and independent parts.
        </li>
      </ul>

      <h2>II. Purpose and Role of Components</h2>
      <ul>
        <li><strong>UI Construction:</strong> Components are used to construct the front-end (web applications).</li>
        <li>
          <strong>Reusability:</strong> Once a component is created (e.g., a
          button, navbar, or image with a rounded border), it can be reused
          multiple times, ensuring consistency and saving time.
        </li>
        <li>
          <strong>Modularity:</strong> They help organize code into smaller
          logical parts, making large apps easier to maintain and debug.
        </li>
        <li>
          <strong>Data Management:</strong> Components can manage their own data
          (state) and receive data from others (props).
        </li>
      </ul>

      <h2>III. Characteristics and Structure</h2>
      <ul>
        <li>
          <strong>Function-based:</strong> Modern React uses functional
          components with Hooks instead of old class-based ones.
        </li>
        <li>
          <strong>JSX Output:</strong> Components return JSX that represents
          their UI.
        </li>
        <li>
          <strong>Single Root Element:</strong> All JSX must be wrapped inside
          one parent element (like a div or &lt;&gt;&lt;/&gt; fragment).
        </li>
        <li>
          <strong>Nesting:</strong> Components can contain other components.
        </li>
        <li>
          <strong>export default:</strong> Needed to reuse a component in other
          files.
        </li>
      </ul>

      <h2>IV. Naming Conventions</h2>
      <ul>
        <li>Components must start with a <strong>Capital Letter</strong> (e.g., App, Header).</li>
        <li>
          React distinguishes components (Capitalized) from normal HTML tags
          (lowercase).
        </li>
      </ul>

      <h2>V. Usage</h2>
      <ul>
        <li><strong>Importing:</strong> Components are imported into other files where needed.</li>
        <li><strong>Rendering:</strong> Used in JSX like &lt;Header /&gt; or &lt;Wrapper&gt;&lt;/Wrapper&gt;.</li>
        <li>
          <strong>Root Component:</strong> App.jsx is the main/root component,
          rendered inside the div with <code>id="root"</code> in index.html.
        </li>
      </ul>

      <h2>VI. Relationship to Other Key Concepts</h2>
      <ul>
        <li><strong>JSX:</strong> Components are where JSX is written.</li>
        <li><strong>Props:</strong> Pass data from parent to child components.</li>
        <li><strong>State:</strong> Store dynamic, component-specific data.</li>
        <li>
          <strong>Hooks:</strong> (useState, useEffect, etc.) allow functional
          components to use React features.
        </li>
      </ul>

      <h2>VII. Interview Questions Related to Components</h2>
      <ul>
        <li>
          <strong>Q:</strong> What is a React component and why start its name
          with a capital letter?  
          <strong>A:</strong> Reusable UI block, capital letter helps React
          distinguish from HTML.
        </li>
        <li>
          <strong>Q:</strong> What is the first file loaded in a React
          application?  
          <strong>A:</strong> index.html → loads main.jsx → renders App.jsx.
        </li>
        <li>
          <strong>Q:</strong> Purpose of div with id="root" in index.html?  
          <strong>A:</strong> It’s where the React app mounts.
        </li>
        <li>
          <strong>Q:</strong> Difference between component and function?  
          <strong>A:</strong> Both are functions, but a React Component returns
          JSX (UI), a normal function returns JS values.
        </li>
        <li>
          <strong>Q:</strong> Why use <code>className</code> instead of class in JSX?  
          <strong>A:</strong> Because <code>class</code> is reserved in JavaScript.
        </li>
      </ul>
    </div>
      <hr />
    <Fruit/>
     <hr />
    <Colour></Colour>
    </div>
  )
}


function Fruit(){
return(
  <div>
    <h1>This is the 2nd Component </h1>
    <h2>Apple</h2>
  </div>
)
}
function Colour(){
return(
  <div>
    <h1>This is the 3rd Component </h1>
    <h2>Red</h2>
  </div>
)
}

function sum (){
  return 10+29;
}

export default App 
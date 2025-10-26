function Main(){
    return(
        <div>
            <h1>Importing and exporting components form User Files </h1>
        </div>
    )
}
export default Main 

export function NameExport (){
    return(
        <div>
            <h1>This is the Name Export </h1>
        </div>
    )
}

export function MultipleExport (){
    return(
        <div>
            <h1>This is the Multiple Export </h1>
        </div>
    )
}

export const userKey = "Aji25256254t"


export function NoteOfTheImportingExporting(){
    return (
        <div>
            <hr />
            {/* Default Export Section */}
            <p>
            1. Default Export / Import. <br />
            👉 A file can have only <b>ONE</b> default export.  
            While importing, you can name it <b>anything</b>.
            </p>
            <p>
            <b>Syntax</b> <br />
            {/* Export */} <br />
            export default ComponentName; <br />
            {/* Import */} <br />
            import AnyName from './ComponentFile';
            </p>
            <p>
            <b>Example</b> <br />
            Header.jsx <br />
            function Header() &#123; return &lt;h2&gt;📌 This is the Header&lt;/h2&gt;; &#125; <br />
            export default Header; {/* ✅ Default export */} <br /> <br />
            App.jsx <br />
            import Header from './Header'; {/* ✅ Name can be anything */} <br />
            function App() &#123; <br />
                return (&lt;div&gt; &lt;Header /&gt; &lt;/div&gt;); <br />
            &#125; <br />
            export default App;
            </p>
            <hr />

            {/* Named Export Section */}
            <p>
            2. Named Export / Import. <br />
            👉 A file can have <b>multiple named exports</b>.  
            While importing, you must use the <b>exact same names</b> inside {'{}'}.
            </p>
            <p>
            <b>Syntax</b> <br />
            {/* Export */} <br />
            export const Component1 = () =&gt; &#123;&#125; <br />
            export const Component2 = () =&gt; &#123;&#125; <br /> <br />
            {/* Import */} <br />
            import &#123; Component1, Component2 &#125; from './ComponentFile';
            </p>
            <p>
            <b>Example</b> <br />
            Utils.jsx <br />
            export function add(a, b) &#123; return a + b; &#125; <br />
            export function multiply(a, b) &#123; return a * b; &#125; <br /> <br />
            App.jsx <br />
            import &#123; add, multiply &#125; from './Utils'; <br />
            console.log(add(2, 3)); // 5 <br />
            console.log(multiply(2, 3)); // 6
            </p>
            <hr />

            {/* Multiple Export Section */}
            <p>
            3. Default + Named (Multiple Export). <br />
            👉 A file can have <b>one default</b> export and also <b>multiple named exports</b>.  
            You import default normally, and named ones with {'{}'}.
            </p>
            <p>
            <b>Syntax</b> <br />
            {/* Export */} <br />
            export default ComponentName; <br />
            export const Helper = () =&gt; &#123;&#125; <br /> <br />
            {/* Import */} <br />
            import AnyName, &#123; Helper &#125; from './ComponentFile';
            </p>
            <p>
            <b>Example</b> <br />
            Header.jsx <br />
            export default function Header() &#123; return &lt;h2&gt;📌 Default Export Header&lt;/h2&gt;; &#125; <br />
            export function SubHeader() &#123; return &lt;h3&gt;⭐ Named Export SubHeader&lt;/h3&gt;; &#125; <br /> <br />
            App.jsx <br />
            import Header, &#123; SubHeader &#125; from './Header'; <br />
            function App() &#123; <br />
                return (&lt;div&gt; &lt;Header /&gt; &lt;SubHeader /&gt; &lt;/div&gt;); <br />
            &#125; <br />
            export default App;
            </p>
        </div>
    );
}

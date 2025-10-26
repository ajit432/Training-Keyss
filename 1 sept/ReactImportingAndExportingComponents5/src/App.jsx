import './App.css'
import Main,  { NameExport, MultipleExport, NoteOfTheImportingExporting, userKey} from './User'

function App() {
   
  return (
    <>
       <h1>This Is the Importing and exporting</h1>
       <Main />
      <NameExport />
      <MultipleExport />
      <h2>This is my User Key : {userKey}  </h2>
      <NoteOfTheImportingExporting />
    </>
  )
}

export default App

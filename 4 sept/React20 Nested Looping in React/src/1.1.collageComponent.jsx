import { StudentComponent } from "./1.2.studentComponent";

export function Collage({ collage }) {
//   console.log(collage);

  return (
    <div
      style={{
        background: "#ccc",
        padding: "20px",
        borderBottom: "2px solid black",
        margin: "20px",
        borderRadius: "20px",
      }}
    >
      <h1>Collage Name : {collage.name} </h1>
      <ul>
        <li>
          <h3>City : {collage.City} </h3>
        </li>
        <li>
          <h3>Website : {collage.Website} </h3>
        </li>
        <li>
            <StudentComponent studentdata ={collage.Student }  />         
        </li>
      </ul>
    </div>
  );
}

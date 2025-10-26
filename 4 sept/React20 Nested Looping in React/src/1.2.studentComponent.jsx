export function StudentComponent({ studentdata }) {
  return (
    <div>
      <h3>Students</h3>
      {studentdata.map((student, index) => (
        <div key={index}>
          <ul>
            <li>
              <h4>name : {student.name}</h4>
            </li>
          </ul>
        </div>
      ))}
    </div>
  );
}

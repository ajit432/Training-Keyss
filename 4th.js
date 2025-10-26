
$(document).ready(function() {
      
    // 1. .click() - Handle button click event
    $("#myButton").click(function() {
      alert("Button clicked!");
    });

    // 2. .hover() - Handle mouse enter and leave events
    $("#hoverDiv").hover(function() {
      $(this).css("background-color", "yellow");
      $(this).text("Hovered!");
    }, function() {
      $(this).css("background-color", "lightblue");
      $(this).text("Hover over me!");
    });

    // 3. .keydown() - Handle keydown event on input field
    $("#inputField").keydown(function() {
      console.log("Key pressed!");
    });

    // 4. .keyup() - Handle keyup event on input field
    $("#inputField").keyup(function() {
      console.log("Key released!");
    });

    // 5. .submit() - Handle form submission event
    $("#myForm").submit(function(event) {
      event.preventDefault();  // Prevent the form from actually submitting
      alert("Form submitted!");
    });

    // 6. .change() - Handle change event on dropdown
    $("#dropdown").change(function() {
      alert("You selected option: " + $(this).val());
    });

    // 7. .focus() / .blur() - Handle focus and blur events on input field
    $("#inputField").focus(function() {
      $(this).css("border", "2px solid blue");
    }).blur(function() {
      $(this).css("border", "1px solid #ccc");
    });

    // 8. .on() - Event delegation on dynamically added list items
    $("#list").on("click", "li", function() {
      alert("You clicked: " + $(this).text());
    });

    // 9. .off() - Disable the click event on a button
    $("#disableButton").click(function() {
      $("#myButton").off("click");
      alert("Click event disabled on 'Click me!' button.");
    });

    // 10. .trigger() - Trigger a click event programmatically
    $("#addItemButton").click(function() {
      $("#list").append("<li>New Item</li>");
      $("#list li:last").trigger("click");  // Automatically click the newly added list item
    });
  });
import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="reset-form"
export default class extends Controller {
  connect(){
    console.log("reset-form stimulus connected");
  }
  reset(event){
    if(event.detail.success){
      this.element.reset();
    }
  }
}

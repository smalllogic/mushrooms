import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.addEventListener("trix-initialize", (e) => {
      this.addCustomStyles();
      this.extendToolbar(e.target.toolbarElement);
    })
    this.element.addEventListener("trix-attachment-add", this.handleAttachmentAdd.bind(this))
  }

  extendToolbar(toolbar) {
    if (toolbar.querySelector(".trix-custom-group")) return;

    const dialogs = toolbar.querySelector(".trix-dialogs");
    const group = document.createElement("div");
    group.className = "trix-button-group trix-custom-group";
    group.innerHTML = `
      <button type="button" class="trix-button trix-button--icon" data-trix-action="custom-align-left" title="Align Left">L</button>
      <button type="button" class="trix-button trix-button--icon" data-trix-action="custom-align-center" title="Align Center">C</button>
      <button type="button" class="trix-button trix-button--icon" data-trix-action="custom-align-right" title="Align Right">R</button>
      <select class="trix-select" data-trix-action="custom-size" style="width: 60px; font-size: 10px;">
        <option value="small">Small</option>
        <option value="medium" selected>Med</option>
        <option value="large">Large</option>
        <option value="full">Full</option>
      </select>
    `;

    toolbar.querySelector(".trix-button-group--block-tools").after(group);

    // 绑定事件
    group.querySelectorAll("button").forEach(btn => {
      btn.addEventListener("click", () => this.applyAttribute(btn.dataset.trixAction.replace("custom-", "").split("-")));
    });
    group.querySelector("select").addEventListener("change", (e) => this.applyAttribute(["size", e.target.value]));
  }

  applyAttribute([key, value]) {
    const editorElement = this.element.querySelector("trix-editor");
    const editor = editorElement.editor;
    const attachment = this.getSelectedAttachment(editor);
    
    if (attachment) {
      console.log(`Setting attachment attribute: ${key}=${value}`);
      attachment.setAttributes({ [key]: value });
      
      // 发送一个输入事件，告诉 Rails 内容已更改，需要保存
      const event = new Event("input", { bubbles: true });
      editorElement.dispatchEvent(event);
    } else {
      console.log("No attachment selected");
    }
  }

  getSelectedAttachment(editor) {
    const range = editor.getSelectedRange();
    const document = editor.getDocument();
    const attachment = document.getAttachmentAtRange(range);
    return attachment;
  }

  handleAttachmentAdd(event) {
    const attachment = event.attachment
    if (attachment.file) {
      // 当新图片上传时，默认设置为居中和中等大小
      attachment.setAttributes({
        align: "center",
        size: "medium"
      })
    }
  }

  addCustomStyles() {
    // 注入简单的 CSS 到页面，用于编辑器内的对齐和尺寸预览
    if (document.getElementById("trix-custom-preview-styles")) return;
    
    const style = document.createElement("style");
    style.id = "trix-custom-preview-styles";
    style.innerHTML = `
      trix-editor attachment[data-trix-attributes*='align-left'] { float: left; margin-right: 1em; max-width: 50%; }
      trix-editor attachment[data-trix-attributes*='align-right'] { float: right; margin-left: 1em; max-width: 50%; }
      trix-editor attachment[data-trix-attributes*='align-center'] { display: block; margin: 0 auto; text-align: center; }
      trix-editor attachment[data-trix-attributes*='size-small'] { width: 25%; }
      trix-editor attachment[data-trix-attributes*='size-medium'] { width: 50%; }
      trix-editor attachment[data-trix-attributes*='size-large'] { width: 75%; }
    `;
    document.head.appendChild(style);
  }
}

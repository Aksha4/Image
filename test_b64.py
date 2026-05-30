from PIL import Image
import io
import base64

def _image_to_base64(image: Image.Image) -> str:
    buffer = io.BytesIO()
    image.save(buffer, format="PNG")
    buffer.seek(0)
    b64_data = base64.b64encode(buffer.read()).decode("utf-8")
    return f"data:image/png;base64,{b64_data}"

img = Image.new('RGB', (10, 10), color = 'red')
print(_image_to_base64(img))

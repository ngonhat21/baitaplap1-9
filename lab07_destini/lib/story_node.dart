class StoryChoice {
  const StoryChoice(this.label, this.next);
  final String label;
  final String next;
}

class StoryNode {
  const StoryNode(this.text, [this.choices = const []]);
  final String text;
  final List<StoryChoice> choices;
}

const story = {
  'start': StoryNode('Trời sắp tối. Bạn đứng trước làng nhỏ và một cây cầu.', [
    StoryChoice('Đi vào làng', 'village'),
    StoryChoice('Qua cầu', 'bridge'),
  ]),
  'village': StoryNode('Một người gác đèn đề nghị dẫn bạn đến nhà nghỉ.', [
    StoryChoice('Đi cùng người gác đèn', 'inn'),
    StoryChoice('Đi ra bến sông', 'boat'),
  ]),
  'bridge': StoryNode('Bên kia cầu, bạn thấy một con thuyền và lối mòn lên đồi.', [
    StoryChoice('Xuống thuyền', 'boat'),
    StoryChoice('Đi lên đồi', 'hill'),
  ]),
  'inn': StoryNode('Bạn đến nhà nghỉ và tìm được chỗ trú qua đêm.'),
  'boat': StoryNode('Người lái đò đưa bạn về thị trấn trước khi trời tối.'),
  'hill': StoryNode('Trên đỉnh đồi, bạn tìm thấy trạm quan sát và ngắm trời sao.'),
};

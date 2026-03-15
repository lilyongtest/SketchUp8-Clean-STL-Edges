require 'sketchup.rb'

module MfpLab_StlCleanup
  def self.cleanup_edges
    model = Sketchup.active_model
    entities = model.active_entities
    selection = model.selection

    # 選択範囲がある場合は選択範囲を、ない場合は表示されている全てのエンティティを対象にする
    targets = selection.empty? ? entities.to_a : selection.to_a
    
    edges_to_delete = []

    model.start_operation("Clean STL Edges", true)

    targets.each do |entity|
      next unless entity.is_a?(Sketchup::Edge)
      
      # エッジが2つの面に接しているか確認
      faces = entity.faces
      if faces.length == 2
        face1 = faces[0]
        face2 = faces[1]
        
        # 2つの面の法線ベクトルが一致するか（＝同一平面か）を確認
        # Sketchupのイコール演算子(==)は、わずかな誤差を許容するので便利です
        if face1.normal == face2.normal
          edges_to_delete << entity
        end
      end
    end

    # エッジを一括削除
    entities.erase_entities(edges_to_delete) unless edges_to_delete.empty?

    model.commit_operation
    UI.messagebox("#{edges_to_delete.length} 本のエッジをクリーンアップしました。")
  end
end

# メニューに追加（ツールメニュー内）
if not file_loaded?("clean_stl_edges.rb")
  UI.menu("Tools").add_item("Clean STL Edges") {
    MfpLab_StlCleanup.cleanup_edges
  }
  file_loaded?("clean_stl_edges.rb")
end
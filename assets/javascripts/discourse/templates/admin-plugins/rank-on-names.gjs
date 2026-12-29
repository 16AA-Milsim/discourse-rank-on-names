import { Input } from "@ember/component";
import { fn } from "@ember/helper";
import { on } from "@ember/modifier";
import { or } from "discourse/truth-helpers";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";

export default <template>
  <div class="rank-on-names-admin">
    {{#if @controller.disabled}}
      <div class="alert alert-info">
        {{i18n "rank_on_names.disabled_message"}}
      </div>
    {{/if}}

    <p class="rank-on-names-admin__description">
      {{i18n "rank_on_names.description"}}
    </p>

    <div class="table-container">
      <table class="table rank-on-names-admin__table">
        <thead>
          <tr>
            <th>{{i18n "rank_on_names.group_name"}}</th>
            <th>{{i18n "rank_on_names.prefix"}}</th>
            <th class="rank-on-names-admin__position">
              {{i18n "rank_on_names.position"}}
            </th>
            <th class="rank-on-names-admin__actions">
              {{i18n "rank_on_names.actions"}}
            </th>
          </tr>
        </thead>
        <tbody>
          {{! keyed by id: the controller replaces row objects on every edit }}
          {{#each @controller.prefixes key="id" as |prefix|}}
            <tr>
              {{#if prefix.isEditing}}
                <td>
                  <input
                    value={{prefix._edit.group_name}}
                    type="text"
                    class="input-small"
                    placeholder={{i18n "rank_on_names.group_placeholder"}}
                    aria-label={{i18n "rank_on_names.group_name"}}
                    {{on
                      "input"
                      (fn @controller.updateEditField prefix.id "group_name")
                    }}
                  />
                </td>
                <td>
                  <input
                    value={{prefix._edit.prefix}}
                    type="text"
                    class="input-small"
                    placeholder={{i18n "rank_on_names.prefix_placeholder"}}
                    aria-label={{i18n "rank_on_names.prefix"}}
                    {{on
                      "input"
                      (fn @controller.updateEditField prefix.id "prefix")
                    }}
                  />
                </td>
                <td>
                  <input
                    value={{prefix._edit.position}}
                    type="number"
                    class="input-small"
                    min="1"
                    aria-label={{i18n "rank_on_names.position"}}
                    {{on
                      "input"
                      (fn @controller.updateEditField prefix.id "position")
                    }}
                  />
                </td>
                <td class="rank-on-names-admin__actions">
                  <DButton
                    @action={{fn @controller.saveEdit prefix.id}}
                    @label="rank_on_names.save"
                    class="btn-primary btn-small"
                  />
                  <DButton
                    @action={{fn @controller.cancelEdit prefix.id}}
                    @label="rank_on_names.cancel"
                    class="btn-small"
                  />
                </td>
              {{else}}
                <td>{{prefix.group_name}}</td>
                <td>{{prefix.prefix}}</td>
                <td>{{prefix.position}}</td>
                <td class="rank-on-names-admin__actions">
                  <DButton
                    @action={{fn @controller.startEdit prefix.id}}
                    @label="rank_on_names.edit"
                    class="btn-small"
                  />
                  <DButton
                    @action={{fn @controller.deletePrefix prefix.id}}
                    @label="rank_on_names.delete"
                    @icon="trash-can"
                    class="btn-danger btn-small"
                  />
                </td>
              {{/if}}
            </tr>
          {{else}}
            <tr>
              <td colspan="4" class="rank-on-names-admin__empty">
                {{i18n "rank_on_names.empty"}}
              </td>
            </tr>
          {{/each}}
        </tbody>
      </table>
    </div>

    <div class="rank-on-names-admin__new">
      <h3>{{i18n "rank_on_names.add_heading"}}</h3>
      <div class="rank-on-names-admin__new-grid">
        <Input
          @value={{@controller.newGroupName}}
          @type="text"
          class="input-small"
          placeholder={{i18n "rank_on_names.group_placeholder"}}
          aria-label={{i18n "rank_on_names.group_name"}}
        />
        <Input
          @value={{@controller.newPrefix}}
          @type="text"
          class="input-small"
          placeholder={{i18n "rank_on_names.prefix_placeholder"}}
          aria-label={{i18n "rank_on_names.prefix"}}
        />
        <Input
          @value={{@controller.newPosition}}
          @type="number"
          class="input-small"
          min="1"
          placeholder={{i18n "rank_on_names.position_placeholder"}}
          aria-label={{i18n "rank_on_names.position"}}
        />
        <DButton
          @action={{@controller.createPrefix}}
          @label="rank_on_names.add"
          @disabled={{or @controller.isSavingNew @controller.disabled}}
          class="btn-primary"
        />
      </div>
    </div>
  </div>
</template>

<template lang="pug">
.mt-6.grid.grid-cols-1.gap-y-6.gap-x-4(class='sm:grid-cols-6')
  div(class='sm:col-span-4')
    label.block.text-sm.font-medium.text-gray-700(:for='name')
      slot
    .mt-1.flex.rounded-md.shadow-sm
      input.flex-1.block.w-full.min-w-0.rounded-none.rounded-r-md.border-gray-300(
        :id='name'
        type='text'
        :value="modelValue"
        @input="$emit('update:modelValue', $event.target.value)"
        :name='name'
        class='focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm'
      )
</template>
<script lang="coffee">
export default
  name: 'MxStringInput'
  emits: ['update:modelValue']
  props:
    'modelValue':
      type: String
      default: ''
    'name':
      type: String
      default: ''
  data: ->
    return
      content: @value
</script>

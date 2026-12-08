<script setup lang="ts">
import { ref } from 'vue'

const topLeft = 'top-0 left-0';
const topRight = 'top-0 right-0';
const bottomLeft = 'bottom-0 left-0';
const bottomRight = 'bottom-0 right-0';
const positions = [
  topLeft,
  topRight,
  bottomRight,
  bottomLeft,
];
const currentPosition = ref(0);

function updatePosition() {
  const oldPosition = currentPosition.value;
  currentPosition.value = (oldPosition >= (positions.length - 1))
    ? 0
    : (oldPosition + 1);
}
// @mouseover="updatePosition"
</script>

<template>
  <div class="
      absolute border-2 border-solid rounded-md p-4
      hover:translate-x-2/2 ease-out duration-300
    "
    :class="positions[currentPosition]"
  >
    MOUSE
  </div>
</template>

<style scoped>
</style>


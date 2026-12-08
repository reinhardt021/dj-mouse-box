<script setup lang="ts">
import { ref } from 'vue'
const isHovered = ref(false);

const isTopLeft = ref(true);
const isTopRight = ref(false);
const isBottomRight = ref(false);
const isBottomLeft = ref(false);

const isTop = ref(false);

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
/*
const boxClass = computed(() => ({
  'top-0 left-0': isTop,
  'bottom-0 left-0': isBottom,
}));
*/

function updatePosition() {
  const pLength = positions.length;
  console.log({ pLength });
  if (currentPosition.value >= (positions.length - 1)) {
    console.log('>> resetting position');
    currentPosition.value = 0;
    let newPosition = currentPosition.value;
    console.log({ newPosition });
    return;
  }
  currentPosition.value += 1;
  let newPosition = currentPosition.value;

  console.log({ newPosition });
}
</script>

<template>
  <div
      class="absolute border-2 border-solid rounded-md p-4"
      :class="positions[currentPosition]"
      @mouseover="updatePosition"
  >
    MOUSE
  </div>
</template>

<style scoped>
</style>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

import HelloWorld from './components/HelloWorld.vue'
import TheWelcome from './components/TheWelcome.vue'
import Box from './components/Box.vue'
import TheMouse from './components/TheMouse.vue'

const b1 = ref(null);
const b2 = ref(null);
const b3 = ref(null);
const b4 = ref(null);

const mouse = ref(null);

const positions = ['b1', 'b2', 'b3', 'b4'];
const currentPosition = ref(0);

const offset = ref({ x: 0, y: 0 }); // in pixels

function runaway() {
  const origin = mouse?.value?.$el?.getBoundingClientRect();

  const oldPosition = currentPosition.value;
  const newPosition = (oldPosition >= (positions.length - 1))
    ? 0
    : (oldPosition + 1);

  let target;
  if (positions[newPosition] == 'b1') {
    target = b1.value?.$el?.getBoundingClientRect();
  } else if (positions[newPosition] == 'b2') {
    target = b2.value?.$el?.getBoundingClientRect();
  } else if (positions[newPosition] == 'b3') {
    target = b3.value?.$el?.getBoundingClientRect();
  } else if (positions[newPosition] == 'b4') {
    target = b4.value?.$el?.getBoundingClientRect();
  }

  const targetLeft = target?.left;
  console.log({ target });
  console.log({ targetLeft });

  console.log({ offset });
  const oldOffset = offset.value;
  const newOffset = {
    x: oldOffset.x + (target.left - origin.left),
    y: oldOffset.y + (target.top - origin.top),
  };
  console.log({ newOffset });
  offset.value = newOffset;

  currentPosition.value = newPosition;
}

</script>

<template>
  <header>
    <img alt="Vue logo" class="logo" src="./assets/logo.svg" width="125" height="125" />

    <div class="wrapper">
      <HelloWorld msg="You did it!" />
    </div>
  </header>

  <main class="static h-full w-full">
    <!--
    <TheWelcome />
    -->
    <Box ref="b1" class="top-0 left-0">B1</Box>
    <Box ref="b2" class="top-0 right-0">B2</Box>
    <Box ref="b3" class="bottom-0 right-0">B3</Box>
    <Box ref="b4" class="bottom-0 left-0">B4</Box>
    <TheMouse
      ref="mouse"
      @mouseover="runaway"
      class="transition-transform ease-out duration-500"
      :style="{ transform: `translate(${offset.x}px, ${offset.y}px)` }"
    />
  </main>
</template>

<style scoped>
header {
  line-height: 1.5;
}

.logo {
  display: block;
  margin: 0 auto 2rem;
}

@media (min-width: 1024px) {
  header {
    display: flex;
    place-items: center;
    padding-right: calc(var(--section-gap) / 2);
  }

  .logo {
    margin: 0 2rem 0 0;
  }

  header .wrapper {
    display: flex;
    place-items: flex-start;
    flex-wrap: wrap;
  }
}
</style>

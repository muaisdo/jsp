      const arr1 = [10, 20, 30];
      const arr2 = [40, 50, 60];
      const concatResult = arr1.concat(arr2)
      console.log(concatResult);

      let sum = concatResult.reduce(
           (accumulator, current) => accumulator + current, 0);
      console.log(sum);

      let sum2 = concatResult.reduce(
           (accumulator, current) => {
               console.log(accumulator, current);
               return accumulator + current;
           }, 0 );
      console.log(sum2);
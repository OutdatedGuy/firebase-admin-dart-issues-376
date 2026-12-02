import { initializeApp } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";
import { onRequest } from "firebase-functions/https";
initializeApp();

export const helloWorld = onRequest(async (_request, response) => {
  const arr = Array.from({ length: 2000 }, (_, index) => index);

  const firestore = getFirestore();
  const bulkWriter = firestore.bulkWriter();

  for (const index of arr) {
    bulkWriter.set(firestore.doc(`collection/${index}`), { number: index });
  }
  await bulkWriter.close();

  response.status(200).send("Yay! Client did not Timeout");
});

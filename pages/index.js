import Head from 'next/head'
import Header from '../components/Header'
import Banner from '../components/Banner'

export default function Home() {
  return (
    <div>
      <Head>
        <title>Netflix Clone</title>
        <meta name="description" content="A Netflix clone built with Next.js and Tailwind CSS" />
        <link rel="icon" href="/favicon.ico" />
      </Head>

      <Header />
      <main>
        <Banner />
        {/* Rows of movies will go here */}
      </main>
    </div>
  )
}

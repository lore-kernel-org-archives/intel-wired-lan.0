Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E17606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 11:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8vAituCT;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iBU17Rmn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 346A14070F;
	Tue,  1 Dec 2026 11:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wgskBqEn_HWg; Tue,  1 Dec 2026 11:13:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 714094071D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796123604;
	b=CasqMhMSAMH5R1MjPWwq6yzTWDDmo8mzwpTaClImqqgAHBw87FnH9IMascN0kSeOKCWp
	 Inv5w+rTODpPpMOcq0sqNeKq9sJYVvCxsfAFmOOGucTsncCKFqRWdn6K3+Lxjyx3xyAnQ
	 VYC24Be+jjoGVdtj1NW7wkO/CJXUtzYUK+1WF3IMF2IjvjZ5hxaqLrkNN6Ho2VQ6t24j7
	 hT0qAVg/e5A+GAOVwX4gPo9LWW7D/sv0iOoLsTio8UIayBeq2UlImju7Y/SN7iHw9wE3W
	 vIYSboxpt8y3RBjPiJn92oPaxZMoawtY2ZUKRaWV9gD7KMpzJbTNxWbhXhD8S0Tg6uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796123604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
	b=W/HeSdmHqE+5lER3npPouLJSXB706y4/V7TgW6b/n+xgWL/a3WM7iIC/1gI9C8O3lTJl
	 zhq+qvJjtWPDuPrsk2RR0yix1GjbH2PQV5kpMm05MEvgo26G/cb6DQPKlkUbA1luzVrH0
	 kGnGLG9KtxPU/Oy72rW4kxH1DjQOlB3MeAuOfLLldQq1TDh7dKrgp0OIdPZJo/H9DgXZ5
	 HFKGs8xUm3rTYIk6lHhBMqzOB/lojKC2azfougrz0tM2JOWIzC4HBROJQDRI+gLAVCTN0
	 ZCz4n8MJuvtm0lMCShafNThxLIQct6tXJeakh/5LmXgY8tgc5rNZUjXivSJlh5Y/tWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796123604;
	bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8vAituCTDHeXRBOvgRSgaag0ZQfQ+exvOKen3fWmNhrr4BQyuz69M7imlRaylqaO1
	 E9h/0J+JYYZS6pIdBGJ8LqN+gPp0zsUrx24q9Q9BSzOlN86t0+6hlg6TDVNzqQ/iHO
	 HK1do4JcGUVM3bS1qb9BaeKlM1f28FTl0PhmWcOB1/XtEEzdiCi5B2H5nLXrck2JeQ
	 wosquNyYsnAi+tDTmlWevoye6EjfuJSfc8ljYBjcT07dMabIxOqStKgFnVDyuz6kYy
	 r6PpCwaUS0jpo+hQMKvoD6zCofjqso01YTyedUyOZIpqbODLM37sNcw38XHMFJh9UF
	 kaApPOGMo6F3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 714094071D;
	Tue,  1 Dec 2026 11:13:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E36A2373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 11:13:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D4A9880EFD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 11:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v4ZafQPHjyHx for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 11:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 66CE580EF4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.43.54
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.43.54;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=tariqt@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=iBU17Rmn
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012054.outbound.protection.outlook.com [52.101.43.54])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 66CE580EF4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 11:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UXD1qYOG/hvM5BmYjMLG2SV5hsu0i0ench/ZB8buGfw=;
 b=iBU17RmnKJVJVDWYQvGyipC+KvaX85ipJwB9qFoWz59VEI0mPCD/V5Ud7l0IQhYXBjAZRDgwL1y4nbSoesupE9FAZAH8s/HbhWrzFss/uwNa98iNR3qXbj32NKOv0n2b5Nk2s01O3fhUcyarXSk8PoRtWnKHTfEarMTwPKP/DAHExr5M3HAkTq6RFLGBXQdUmc6OTP8FgbuPLBrz4r488fXfdbIfbDtlWlfKJlteYD3qCxKU1Cy+Vx18KiMnZh59FJQ2NxMvGlkWHmjmbuG8eVSexhAb0bOQMLeU5TaQDejOLEPewTl0k7DUyAq68c5BgaU3S+zLSJ5xhLtlpYNQrQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CY8PR12MB7242.namprd12.prod.outlook.com
 (2603:10b6:930:59::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:13:10 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 11:13:10 +0000
Message-ID: <2efb7f39-7ff5-4efe-9a97-5e9c9d360b87@nvidia.com>
Date: Tue, 1 Dec 2026 13:12:50 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 01/16] ipv4: introduce CONFIG_IPV4 to decouple
 the IPv4 stack
To: Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, Chuck Lever <cel@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Elad Nachman <eladv6@gmail.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Jiri Pirko <jiri@resnulli.us>, Alex Austin <alex.austin@amd.com>,
 Andy Moreton <andy.moreton@amd.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Arend van Spriel <arend.vanspriel@broadcom.com>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Varun Prakash <varun@chelsio.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Willem de Bruijn <willemb@google.com>,
 Marek Lindner <marek.lindner@mailbox.org>,
 Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>,
 Sven Eckelmann <sven@narfation.org>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, Matthieu Baerts <matttbe@kernel.org>,
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 Julian Anastasov <ja@ssi.bg>, Allison Henderson <achender@kernel.org>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond
 <sidraya@linux.ibm.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
 Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, Steffen Klassert
 <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Qingfang Deng <qingfang.deng@linux.dev>, Julian Braha
 <julianbraha@gmail.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Eric Biggers <ebiggers@kernel.org>, David Disseldorp <ddiss@suse.de>,
 Ard Biesheuvel <ardb@kernel.org>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
 Tim Fuechsel <t.fuechsel@gmx.de>, Kuniyuki Iwashima <kuniyu@google.com>,
 Martin KaFai Lau <martin.lau@kernel.org>, Amery Hung <ameryhung@gmail.com>,
 Alyssa Ross <hi@alyssa.is>, linux-rdma@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-net-drivers@amd.com,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org,
 brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com,
 linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-nfs@vger.kernel.org, b.a.t.m.a.n@lists.open-mesh.org,
 bridge@lists.linux.dev, netfilter-devel@vger.kernel.org,
 coreteam@netfilter.org, mptcp@lists.linux.dev, lvs-devel@vger.kernel.org,
 rds-devel@oss.oracle.com, linux-sctp@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, ipsec@lists.linux.dev,
 linux-security-module@vger.kernel.org
References: <20261127171824.27362-1-fmancera@suse.de>
 <20261127171824.27362-2-fmancera@suse.de>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261127171824.27362-2-fmancera@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CY8PR12MB7242:EE_
X-MS-Office365-Filtering-Correlation-Id: e842174e-6eff-438b-6895-08df4f9c1528
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|18002099003|22082099003|3023799007|56012099006|10067099003|11063799006|261022075727099003|261026121527099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: qHIx/wI9zETiEUpXLjbgxsmNjEodEHKM0ANFvJT0F+6CvsYYwiYijmorJTXeEGs08ONdD/g/aoBXsPil2KyJ5BPo09EcFNKMfR6Kkv+SnorTNz0ImQn9dfJAC3zx3LQUQdRZFZluEvzsU9CUUd6v11rje+MVZZJkXV346qiz/7OOYZl5YdWYvSdvP2TqEgoBU8yEc1q9qzCLi3bFyTCIhzayAyYrh4JDvY/zJBoIWfccZqMUOD+QMKvxGMJPjg3WYOCay2ymtUhiL+v6PHZkRi+yCby2o9bcO1VG3w3BQdLabIydSud10g5XgI5+BNIzJEoqu8keabJQItX01TCZI4q9oI05RSD7Pu5M0KwZPxSu2wH1aBnAvp++85yTBSQarTFVRIAj4VZyfcCIGLIP30ttpq7bNDswb43EoCI62Aq8+dM9FS6KNctFBI/ICvyJTOYdu2e4J7xSPewRcCR42mnVikk2Wy6E1Z6Z5wjcIhMxim5tV5pkFzIk9rgQQIGAQ0jg84neY4otPpwJy5SOqtNKR1CTsg5M6yqz0pLD7WB/RgQIQ8BKtH+ZYqz0DGgLQwozdVOclP+wNeZd+AdWCGH2hKPsRASnOkXvD32S/7NqSV7a0S7IWch7Ttm3uUzIcU2otjiGh/mOWGUx9Q2UL+20Gy2z0rDe661HFa2XP2w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA4PR12MB932075.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(11063799006)(261022075727099003)(261026121527099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2h2U0tLbXVqcWVmUVd5WUllcXA4cTJlUlJ3enVOVFhrT3Z4dmc5SWFBZXpZ?=
 =?utf-8?B?Z3c5bFhjMmQ2U296WTZuMGpVeThzcEJNdHd1bDNtbEliL21ObTAwY08rZnZO?=
 =?utf-8?B?bkNHemVtMFNsd0RtRCtyMXdRNWVRVGw3N1V6TnplcU5vQkF0ZlZnbWNvMjlo?=
 =?utf-8?B?MG4yaG92Qk9Xc3o1bWFNL2M2UUdnalIybUxZNFkveERwWEkxbTdrUkh6Sm9s?=
 =?utf-8?B?c3BLdHFhZGxRdXB6Sllzd2dNV2JmK0lrMFFCVDEyVFpSUHdtQ0k4bmp4SGcw?=
 =?utf-8?B?bjE4MkRiTVhWb3U0bVBSSWFNMzNibDF2WXJqQWllbCsydEppK3F6Z2YvbDRI?=
 =?utf-8?B?ekN5WEQ2bUJXU3l1ajk2U2IzSllLWkgvNU45ci9FeUlBREdNOTNwOXN4eFdG?=
 =?utf-8?B?TjA0aEk4RUgwOXJNdDhrT080Y3pKc2Z5YVJHMUQyZE1nSXV1N3JRUE9uL3pZ?=
 =?utf-8?B?QXk0TFZSMVd6NTVpellta3FadTFBeEUySnh3R0JFT1RaODNaaFhoVkJNNkQw?=
 =?utf-8?B?bmIvQXFRbkRHSmY2SWJzcERTRG50T05VamU5cGNXL2FRUm1XNGhQeHNGY2Rp?=
 =?utf-8?B?OE1jZStuUmpIY2hYdGdycDBZR3JTUkpsS1NNWmlGbEo3OVJqdzZ0K0RzWStG?=
 =?utf-8?B?b0xrSytucW1OQUNwTVh3akR4TVU3TWI5VFA1SCtpZWtXWEUvVzZWS3RoN25Q?=
 =?utf-8?B?Y3lDeHpDbUpLRVZDRmNJNmQ0Y0hBYmVsN3hSTUZqTytVVWIwcUl5cDdQNkNw?=
 =?utf-8?B?MWxMdFVqT2MvVk1NaDhWK1VTQkplT2Rza1Q1S1pReVAxNG5uRGVIQVNITHox?=
 =?utf-8?B?UnBYanV5TzFoSWJZeXozQVVvM3ZZbm1ieGduWXdDb1ZLNEZzQVBOSjNpWGov?=
 =?utf-8?B?Yll5emI1dmdBMkJ2WURXdWdBNGxQRXZ6NWdTaDU0eVA3T2twdHk5Nk9TZU1Q?=
 =?utf-8?B?cVA5ZUN4YlA2cUNtL0RuTzdYa2ZMQUF6ZzB5Tm9lWENETFBLTmxLbHhPV0cy?=
 =?utf-8?B?cEdRTFhaM1RFb3dqaGV3dERVUkxINEZFSExCYjAxOE5aSmU0dVRLWEdBUEZH?=
 =?utf-8?B?NkYxaStDTFRHUk1XbUt4U3hPVXpUVEprOCtuczVKSXRFTitqK2JIbnBFTElU?=
 =?utf-8?B?R2luZGpJcGloTnN3TlQ5cTlSUTNBMGQ2QUpLUGhINTNYc1RqQUJzNEFHWFQ5?=
 =?utf-8?B?SGt3WWx2a2lIVjhBNVovNzZma2YzdklKSFhRMy9VOVlvODR2OGw4NWwvcnJQ?=
 =?utf-8?B?eEQ3MndOQmhscG4rN0I3V3VuWlBTelU0bmRSYWo5Vk1WcFBCNC9zajFUMGYz?=
 =?utf-8?B?TWttTktyakR2ZFVLWWM0TDhiMzZ0dUIvWDI3OUl3aDZQam14MTN1TStUdHNH?=
 =?utf-8?B?NVBnK1BoRTBMdU5kZFpIeDlqZDQwaGRuK2ExUWtyaG9qZGFlYUpXVXorS0VW?=
 =?utf-8?B?ZW44M0JzQ3RodGUyK0c1UEw3ZmdtemlFa05EZjBEaVB0T3l4ZHlwSnVYUEFs?=
 =?utf-8?B?b0tpbjlnZE5EaXJGTnpuWWlQTkxyYUE3cTVua25RL3RiTkhFWlFHUU9iLzds?=
 =?utf-8?B?WHNNVnRCTkcvU3JMd0I0ZE13eTE0VXE2MUxzdjRldlJNYzRDSDc4MUt0ZWs0?=
 =?utf-8?B?Tzd1NVJhT3ZINnJZZlMyVDhiWklCZUowajArdE5OMENEQ3RLME15WDBkQjdi?=
 =?utf-8?B?SmtrZXdGaUxld0VCWnFDOGRscVB1S2hWVSt2MjFpN20xT2VWZkxrQllsYzZl?=
 =?utf-8?B?V0RXQTk2VnhOZnNmV3ZLYzRRTjVNSWxmU2d5NkV4Ti8xc3hTNmZ4bno4bklD?=
 =?utf-8?B?YS94ckZVanBZZlRieHhXL3h2d2NoVmxGK3hEdEdsdjUxc0FHYm9VYzJ2c0NJ?=
 =?utf-8?B?cjg2bmxNNTRUUmxnQXdkcEg3d1ZQNWpzMERIWUdWYkdxUXkvVVBZUTdBM0g1?=
 =?utf-8?B?V0VmbmFYTDYxU1g3ZElBcUNDd083Szd5NExsdU43b0lFcEhodEZoemFuTGc3?=
 =?utf-8?B?QTRueHkwMzVqcjhuMnU5YXJoTVBobWFMd1dLM01uVTJUWWRCMWVYNDF0TXFB?=
 =?utf-8?B?RDZrbHBiSmhwbi9uK2FLOHlBdTMvVW1hM1g5TERoZk1xSUZJMDZET00rTkZL?=
 =?utf-8?B?emxCb3Vhb2M0QlNqTHFkWEJCZ3pXSnJ4dUYxZG94WVh1RFM5OXl1TW9vbDBi?=
 =?utf-8?B?YzJ4TkJKQXVONFNjNXF2L0Q5MnlEVnRmaE9EQnFjdVB5MDFnTCtBTktrNWQw?=
 =?utf-8?B?TGR6dmF5d0FXL3UrM3N4R3VkN3VKUWNwQzBUK3FlOWNpaXZhQXRUVkl5emxa?=
 =?utf-8?B?UVhFMzJBQUVFVHlmS1YvQTFLQ0hrSkRqQThTdGpzUjZpYm8yaGJLZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e842174e-6eff-438b-6895-08df4f9c1528
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:13:10.0465 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ahVIAmfR3+G2OSlxJrJOv8cIIQNmu34OqE0SnogPK6Zsbl8pum9eW8zIwnhtz5zqTuPOKKds0/uZSfC4pSI20Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7242
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 27/11/2026 19:17, Fernando Fernandez Mancera wrote:
> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 
> Acked-by: Chuck Lever <cel@kernel.org>
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
> ---

[..]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> index 925ee25d05b4..99d998aa7e9b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Kconfig
> @@ -12,6 +12,7 @@ config MLX5_CORE
>   	depends on PTP_1588_CLOCK_OPTIONAL
>   	depends on PCI_HYPERV_INTERFACE || !PCI_HYPERV_INTERFACE
>   	depends on HWMON || !HWMON
> +	depends on IPV4 || !INET

Is this one needed? I don't see what in MLX5_CORE itself uses IPv4.

MLX5_CORE without MLX5_CORE_EN builds today with INET=n, so with no
net/ipv4 at all. All the mlx5 users of IPv4-only code are under
MLX5_CORE_EN or under options that depend on it.

With this line an IPV4=n kernel loses mlx5_core, and with it mlx5_vdpa,
mlx5-vfio-pci, fwctl and mlx5_dpll, which do not use IPv4. It also
makes the MLX5_CORE_EN change below redundant, as MLX5_CORE_EN already
depends on INET && MLX5_CORE.

 >  config MLX5_CORE_EN
 > -	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE
 > +	depends on NETDEVICES && ETHERNET && INET && PCI && MLX5_CORE && IPV4

This one is needed, and it is enough on its own.

Unless I am missing a user in the core, please drop the MLX5_CORE line
in the next version and keep only this one.

Thanks,
Tariq


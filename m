Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C349606A684
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 13:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FbnCrhzF;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OyM392IR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 431EE4059C;
	Mon, 28 Dec 2026 13:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ob_Pw8g_WOCG; Mon, 28 Dec 2026 13:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AD96B40598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798462923;
	b=ntS0d9/aquolSXKE0/AE4mhR2gx3wLfjTbC78xZcjbDRr/IEMXfLvHIJZsk7DPhQfPJl
	 BMgwXSrHZ72scII/B7bJ4V+P7qFCorOSHEmtwjkzNJla93EJiePgRdvwhJ1cZM3+3gtNd
	 Mk9H+sLrjZtLNFehWPM5+wplN/+Fd/hExQb/9PYr6M+/A22a3dIs4Pe3US6Kssa7hoAt5
	 hZn3lp9k0LtIqhtjlFaMF12zZRfFD47rC0laN/Qvy3EBBQEYpivgbIdnt8uoUxsKsR0hb
	 oDCNoMs35NGQ35/aEdpeSw4aRjFEIpp1b001Ap7AJKG9l0MzxaKUy/uxuWF45HgXxBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798462923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=M6v4dZ4PLyOvxC2169IV4uXfyx4vhk4NowvNba8fvxA=;
	b=G9fflzwVMLrtniR0CuCsXaPafEcyw4n018oT5Ggjl/P0EfgmyIbsvWihvNg2EolnKRsL
	 MvXrnUdzNqqDadAreNAQqMksFKDLwLKsPoYpipymYIhSytJpzYDQ6J8sZDCwAowJV6ECb
	 amyDUAAizcMnCMwUA7ZEw5WBdyGWfSBm6zuAcwLDnfiMcritBYlZdilVHsqikFzTmFeKJ
	 QpWBYtg7+oAPGqkPK9/MImALCB8Rsj50v/TYxh8d+JQNSQzh1HwNQzb5E37h7en1IcPPE
	 uwyny3HoxIB8StRc4JsPce+eZKMXFPnX1DGl17CVkpt21cUtI4cGdAN/LDAGsG7uTcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798462923;
	bh=M6v4dZ4PLyOvxC2169IV4uXfyx4vhk4NowvNba8fvxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FbnCrhzFg0N6IuRdYizRc+dEtuGQLTW78VSwh9C7VwWn6NThnZavhhLET9JXsmvRs
	 52pu9KZvnbMjczu0VERWWqOD1jqEyvDk++nIs1Pz17RInnTGjJD3qOlaG1XeN1ckrz
	 734poOKtwZpJ9z5TUA9hzf1a1mCw7S4EQb1+yVrOS8RLCVzgWVOw+eR0Fz31pQyCJ1
	 DeWfU4FVXxdRXQCXDHXXra/H1O7M5a+Wg1XfPzumOGDCYY+wwPBW8gw/XFuU2f/ZD5
	 GxfObHok+6DMPd0dWeZaqETfQriL0ttpdDd1pgtYcYD1ZCdHZFFiH+RfE0NYyN2QWx
	 jGpHwi3/B7uvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD96B40598;
	Mon, 28 Dec 2026 13:02:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 05FA849E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 13:02:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E045480780
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 13:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rSfL56yRrIWx for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 13:02:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B2FA780769
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.93.201.35
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.93.201.35;
 helo=cy3pr05cu001.outbound.protection.outlook.com;
 envelope-from=gal@nvidia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256
 header.s=selector2 header.b=OyM392IR
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013035.outbound.protection.outlook.com
 [40.93.201.35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B2FA780769
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 13:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M6v4dZ4PLyOvxC2169IV4uXfyx4vhk4NowvNba8fvxA=;
 b=OyM392IRlw0jydcv+nX7HTUBEhxR4tsPjoeHzanFyiIeMt21j5/l83C1/sBfqh97K/cO+GJVE/pCrdyToXaEaK9hYEELb2a9E0ds0t9PtOoiw/jDSIfVanUP6Ba+z1zdBWUZoaU5vtGlbRrgx1+xtTjflcXsN/z+R7dpRu78wpUASGRHuWluIOlGRn2XHnIFn68oqvSGSz6DWM5MvZ6FGUkkA9v54CGa99yAxDO8AgiB0JdRnSh28xukKw2PBwQCNFoSRVPH73mIm6PqDZsnI/96SdIcCI+2xRdElgULy/UGRWjELQ3xv6IMZIAZ6Ic4gTLb6o25xPm7CyDOmI0huA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5248.namprd12.prod.outlook.com (2603:10b6:5:39c::15)
 by CY5PR12MB6454.namprd12.prod.outlook.com (2603:10b6:930:36::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:01:57 +0000
Received: from DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385]) by DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:01:57 +0000
Message-ID: <974fb2b8-2392-4139-a6ca-74f4601c556e@nvidia.com>
Date: Mon, 28 Dec 2026 15:01:50 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: Danish Khateeb <danishkhateeb03@gmail.com>,
 Willem de Bruijn <willemb@google.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
From: Gal Pressman <gal@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To DM4PR12MB5248.namprd12.prod.outlook.com
 (2603:10b6:5:39c::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5248:EE_|CY5PR12MB6454:EE_
X-MS-Office365-Filtering-Correlation-Id: 33c041b6-1795-46fd-3d8b-08df64e2c0a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|7416014|1800799024|23010399003|11063799006|56012099006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: xuMQDmMTsTcgjWYhQNLJK9Tgnc9f51F3R4msS1P1CtUEQKoGXP6EJOreQWl2MAXy069Nx79Hm17VLTyv7VmXv5AkFYCzs55L4FWOwYS3boZ0ab16a0SM6k9wjxT+5vc5lkRMdh45JPvsVR+QKmh88PAKSTDrl2g2JckDLYRz2qTkIWpKGv6rXrYZd4B4Mutu25D3Qvxa5L2sEpqRle65TxqXKFaWWF8RF/mB2fhTxxe1WSDqio0Q09Gma3Vv1hg+PHpNuBm25qGLHl2fclE+uE6yQSsLEt+XKgoCKwJxKVE24NFFpXDJnfMchxRaBfIm/e82edRG9ub1W73cIjdgipaEjDJkV94Jz9qeUR6OoHV2U2g1Mm3ri5W/KfBpzrLcqWM9Bn+BZEXI+gr14W/xy1x/D7oz4V3p9GTjLgfOlbV2zBxtdNpvYZLVQltnCvFnlZAM6xYCvH3Mlcu99kIMl/w5YEUUMaZXJxEfj0RZO8Yao9W3XlqHMTocT4O0LshREjzI0xNuW4n/Jpbe4NVmKGjJbQdcymfxCjbjtOh0Tz33ENBaV0YO5UaVYSd5hGGloEy1uie82NFHeZjIgqucrlctQGlKHijnrzUcoT1gVyQdlcPaF621wnw8HK9jJ1F5bdtMto4ydaI8L54HBGf1RnK9rtWhvvvklv3q0pPqBCA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5248.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(7416014)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjJ2VXlxY3ltckNPbnVxWjFhYWlHZUlUVnhYbFd4UTN2RFI5VVpEam1SYklW?=
 =?utf-8?B?U3U3MFhlOFl1RHdGc3RKRUJsNGxtekNOVnU2RktDbFhYUStLTWU1RzQ0Q1NB?=
 =?utf-8?B?c0VBYk5zU3B3QURjbTJDdm9WNDBTSndFVkJnVTFoTXpVbkxvYkFRNHh6dWZY?=
 =?utf-8?B?OTFjRSs0NFovcHp0YjZiTjlCZXlISmladjdQYlNrV3gzNXZWYjJjbDVyMVdD?=
 =?utf-8?B?RnZTNjdtQVlFRnlDZnNERXlocUphdFoyTS9IQzd0VE9kUHNVRnF6SitVSUJz?=
 =?utf-8?B?Q3pIeXMxRmtpN1loZENVTVprc0dkY0xhakIxbWpWVHo5OC80VS9XR1V3TlQ1?=
 =?utf-8?B?REtkckJFUFloSElsZGhScythamJBdTAvQ2dOMTdQZ25Pd0dockN3ZmNXUU5j?=
 =?utf-8?B?MkRycFJiUnFTb3E3OWpNaVUybjJweVVTRGd3ckdUYlRwMDlBMSt1clZVSGVR?=
 =?utf-8?B?RmNWR2JnaGxPTkpZSnVvb1VveWFlVHE4aE9CMENFS0NLNzRCTFVER2F2Q0Fa?=
 =?utf-8?B?SmZyK3FRR09xVnN4c1ZqSHd6NEdNMjZiSGRZNGdwUlRzaDVnSUhhNjNtK3NT?=
 =?utf-8?B?UExoaHAwYlBMb2M4N3E5bndwS0NZNmU4T3ppVTA1MDZmL1hVa0NJblFEc0RZ?=
 =?utf-8?B?NDMzSnlIbWN5WE5WQzI4RllJODY4ZGE1L2MyMWI0aTJIUkRldFlnRUpvTE9i?=
 =?utf-8?B?L1JGZWJicGthcnRqMDE5Z1haL1RJVndSbUdsZlNJcHNhNVU2bkxJVGZKdzRL?=
 =?utf-8?B?TWpXM3pyckZLQTRNNWhkWFN6VUpvekVFK0RUcHZ3aWlvbUFqdVlyYXFsOHgw?=
 =?utf-8?B?SGZCenZrek12ZHZad2ZKK0ltSVVhWldnSGNjcmd2TGVXRDNCT1hjOTgySjVG?=
 =?utf-8?B?aDhxTUp2MHYrRE1kR01oQy9RY1I4RkxTaEtENndEQ0Ezb091aFFrMjFCcGdy?=
 =?utf-8?B?MDBsMEkwL2N5Y01hQWFrNmJnaEhmNHRiTGNPQVFKZFp1UU4vQnJoSzJkTER3?=
 =?utf-8?B?OWN6bFlRcWxON0FlRmczNWZHaEVQV3dOaTk4WkdCa0VlWHV2d3ZZV2NXbkM1?=
 =?utf-8?B?RE1vL0c3QXcwMmZKV2U3Rk1nSlZxTmNOaHpCWlhQSEttL3huL0dQcSt6Wmhy?=
 =?utf-8?B?REt5bjRieVhTWG5tRnFoUnZ2MyttNEZSMnc0Uzc0VkFWUSt2Tks0ZVlJbjNu?=
 =?utf-8?B?ZktGRWR6M2JSOTd5eGJOeFZVN1BTc3lYdWs5c2tlamZyVGZwQXJDZktHdUFL?=
 =?utf-8?B?U1VHcStMbUVQOWhwZVhDWXRhdmdMbUdpL1VFRmhWSCtGN1VPditrZWFVTE1l?=
 =?utf-8?B?clN6TUtuS1lFMUxXWHRKbHo0OW83Z2lLTUF0N2dpQnQ5SEI1cEcyUXBKYmFi?=
 =?utf-8?B?VUFyVnlpNFkwQXhoTVNNcytkUEZkOW1vN2V2WVNCREtOV0UrNkd5TkQrYk9k?=
 =?utf-8?B?VmRTcmxqNFM5dmxCMVR2T2E5Z0JjMzRBbWVhOE1yQjkwcGlnamg3L2lNNkxI?=
 =?utf-8?B?WFRyVmpyclFsb2o2ME5aMTJ1TlFXOG84TTRqYm5SVEt3bXcralBHRXRrVEMy?=
 =?utf-8?B?ODh5aW9KK0E2dGtpSE9ZUmZvb3o4MllxU2tTM0hZZEttaWlPQ0hYSkJaa00v?=
 =?utf-8?B?VkRZMW9FRTNWUGkzV0JTU0loNTlqb0psMWt3STJZSDJTT09SaUJ4bGU5ZVRp?=
 =?utf-8?B?ODBlZDNvYy9EU0ViTUpWSUlLWkxoSkg2QzAvcmlvK0cwdzk3U2ZUOTRPQVNt?=
 =?utf-8?B?VEFVSWVqajNpaGE4VkVscWdTRE03akZHc1Uvd2tveEtxMVVWOExpelE3KzBD?=
 =?utf-8?B?OGg1ZEVIMWN0QVZGRjduMSsxU1JYU1lMcFZ1UkxqQ0RBeDU4YXk2dXo3Y0Ji?=
 =?utf-8?B?N3hrUVo1VUFWZE8zamlYSEFGSStzV1R5QUlyVTZVY0dyMXY2d2pkQjVOZnhJ?=
 =?utf-8?B?Ry9kSVpSalV1UWZEOTRFSHFSdkVndXEvR2cwR2lqQVFXdkU0ZlFJaWlwb1cw?=
 =?utf-8?B?dXNKckgrMkJPRXlSc2pkYVhVV2JlNXYxVXg2TVFPc0J2WkpCc3VNMG51Wkpq?=
 =?utf-8?B?akhqUnJPZDdPOENMY2VGMGRYWnFCbVRaTU5rVTBGUnoxcDhEWEkrNGdOT3BK?=
 =?utf-8?B?RzVIdW9HZnF6TVZyTWdBZlF6Z2NORncvQUF4MmFMR0tqTDN4QWg4R1YzQnZI?=
 =?utf-8?B?c3RJSGpWRkp1MFpkejQyb3V5TTV6V1Y2T1IvSDIzNGpKT3ZTQzlZM2w0Qk9r?=
 =?utf-8?B?bmIxdTBQL2xodzA1UiszQXJqZVpWalFCWmh5Um1KaVFDOWR5dzhRNzJuTkp2?=
 =?utf-8?Q?ZvXOwPXbE2ehJc7Q4k?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33c041b6-1795-46fd-3d8b-08df64e2c0a5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:01:57.0443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rhqk/OUswX6TcRkORjjwB5a5y4P1zwb5hCzovHaatoj91A8a0o8ixaniSjgLLr2v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6454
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/12/2026 5:52, Danish Khateeb wrote:> diff --git
a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1..efd69bf2836a 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	unsigned int sum_truesize = 0;
>  	struct sk_buff *segs, *seg;
>  	struct udphdr *uh;
> -	unsigned int mss;
> +	unsigned int mss, len;

Small nit: you broke the xmas tree.

>  	bool copy_dtor;
> +	__wsum partial;
>  	__sum16 check;
>  	int ret = 0;
>  	u16 newlen;
Other than that:

Reviewed-by: Gal Pressman <gal@nvidia.com>
Tested-by: Gal Pressman <gal@nvidia.com>

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D447606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 14:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HWULJ6nb;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZcUszcp8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C0E540A4D;
	Thu,  3 Dec 2026 14:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EJ6jy06CvSuH; Thu,  3 Dec 2026 14:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE84640ABB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306743;
	b=bn0o03VgPvY6K+JocBaImkiuRUDcPjBfsNK4D0dQcx7YlYayP61324VaPmjrRmnyru7q
	 pn2wWT9/ZUfxVr4Yrhxlf4n4si9McjcekKbwhRttT/lZ6voCA86ba/ohJmLtNZhCkQZcG
	 cPbmYJsg5Vbo3jptFgj+mUJ6pgCBhsuoYlMwBt4E/G8EUR3yvNta/qxt4YRfNjE0pqv+u
	 k68GPBkxI6ztgmxShwvq9dpG0WJXq8heY4zw3GhJdzYlkSr17jgLDNOgoLJcVqcxhNFCM
	 xffPWAas3cycUfdZnc9KsgN+KQmdu21LlWWD9c9+xwGS5psg2DlIIWYt57gz5A63xXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306743;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zB3eBoAPj13uCASTQbqDurIOXbGRJN7gwMd1Iqe0xrg=;
	b=kjwRLeuC+un10sS6G794uILyzBXxcUylNfWg/T3N8veMLApFdnqGJdy6c8NonlyQ4Mwx
	 1A5jzKAO5n/2XYI4UKbzNQPeVN+x56WKp0/l41q/jzHsk5CSPGkqcttMMdxpyuTNs8Bww
	 NFceDeNZKnJ5ET1iUmPZI5fisLATWeVY5bD3jdy5p8oQ8yBecM10frpqujqwP2wV4NKuz
	 e0iFeIoQKBsTEvHlupaJm8eZ7HmV/jc1Ked1ufFLar3GAPHCtDexCXA8YwkUAA8uOGq65
	 tvgJKftvSKv5G3xOR8LcFz6L1dKrqjqGgGHzrvjRBMVL7JriTLNPi7SR/0ozjMDhGxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796306743;
	bh=zB3eBoAPj13uCASTQbqDurIOXbGRJN7gwMd1Iqe0xrg=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HWULJ6nb1V1fIioRtKcLzlb0iiooV5S5lEedp2GGlUfJoYsQob2Ln6+tbp5kj/Q9i
	 lWSDaujhOfPabQ4Y8lW68cWbG9eWZf4tFkKy1WgyPflkrDQweOwxFCXoqUtblB4flP
	 svVx7znrEJiB/McCwUZgr5esbnFKFQRKID36bomOvWoBGIrTdedN4APBc4+tkfvo6+
	 wnIlaQaMy0kRssgbnGjNT0TdQyktI4rAj16jL56tJ/QHHXryOm9h191bLNuYEu1O8Q
	 mpAZ0X3RE70FjKNeM6VGzRzchEEdiWR4jByIur2otb6JbeLxb3Czu58COIPBG9XwfH
	 9t9xHH937HDCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE84640ABB;
	Thu,  3 Dec 2026 14:05:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E92E3DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:05:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 747A440A4A
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:05:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OQQQgjrLmq_C for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 14:05:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5E0A4400A9
Authentication-Results: smtp2.osuosl.org;
 arc=fail smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=maciej.fijalkowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ZcUszcp8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E0A4400A9
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796306740; x=1827842740;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=zB3eBoAPj13uCASTQbqDurIOXbGRJN7gwMd1Iqe0xrg=;
 b=ZcUszcp8V572o6NcHy1Ir+DBpCMTk1xVAv1kCh9jXI2hKF6aQ8S53C3L
 o/DR/mJXNLrlxunDa8QpvhoCMgtWqTCkhpLIgQMhbRluFAgGMo3IJaxc3
 FZooq1m7otCfbXzi1+kQ5IujUE0DGlA9yvexC6UZHYf5jSUzexHsGgNRn
 G4r/FC6Q3D0qvLDyGYUfIVZoBwpkEJGylkxzJCrMDfa0DeSelOBebgSLG
 g9VA3anSSZbNr5v0nLYLnRWTHnlQ2h3XyGLERFCcgtTrHKcC2vHwPmNys
 sb1H8Q2cAlxVPA97WnkIzbukNpbxemEldB8SqvJCiQpMR39tSfc6MYMnP Q==;
X-CSE-ConnectionGUID: gvsFGlczQMSfQe9DZJtFJA==
X-CSE-MsgGUID: M8RyVjh1T8+AhJcGh7NTZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5278582"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5278582"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:05:37 -0800
X-CSE-ConnectionGUID: 4Aw2oNPtSdSXU/5sxN1gAw==
X-CSE-MsgGUID: 0dgVHs4jTB6VfCuTXFTVfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14084431"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:05:23 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:05:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:05:22 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.70) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:05:22 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH7PR11MB6676.namprd11.prod.outlook.com
 (2603:10b6:510:1ae::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:05:13 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:05:07 +0000
Date: Thu, 3 Dec 2026 15:04:53 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, Simon Horman <horms@kernel.org>, Stanislav Fomichev
 <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, <intel-wired-lan@lists.osuosl.org>,
 =?iso-8859-1?Q?Cl=E9ment?= Lecigne <clecigne@google.com>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>
Subject: Re: [PATCH net v3 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
Message-ID: <axF3BS31wFUGplAX@boxer>
References: <20261203095647.3448925-1-bjorn@kernel.org>
 <20261203095647.3448925-3-bjorn@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203095647.3448925-3-bjorn@kernel.org>
X-ClientProxiedBy: DUZPR01CA0021.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::15) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH7PR11MB6676:EE_
X-MS-Office365-Filtering-Correlation-Id: 84d1e026-19be-4981-baa8-08df51466f91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|4143699003|5023799004|18002099003|11063799006|261009223027099003|22082099003|56012099006|10067099003|261021123027099003|261021135927099003|261021130227099003|261022115727099003|261028144727099003|261021133027099003|261102123227099003|261021121427099003|261026135527099003|261026121527099003|261026130827099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: CrTKz3A9hdSSE2EH26GJUh3xZY/RDpcpNqsx0+ACTikK9F3E52YsDvVtoWpxYQyXaTspeocLGP3Tz8lfGXFboteNtfg8rw4zFoh9bv1YTCmNfJCWj1XDCmTBo1wpvMTyaLwrUgSZ6MDAPjGMFlnUTwPvedMtABNKyBLnpRV2TDuzYqhRlFjaZx/0X8Jrh4qTV98X8MWZcT3KlcGzTnNaKP0fi/NtmjY2/4LRABzBYkA+on11EKi0wHkNophrsq3g0HQYZKvE6yQhPwFBFUDwt+3vtSNvqLcTvhWZZdtgtPsPJd2Qe1mqwp37D7RxlbBWqy+QT9JNmkA9MWInlNnUdxfz5+t8i4exjYYIiFiYVMytvSw130y3Zh7vOSfAc4bpwZZCa1iZqRROn+W3Qv4lF4gEOI6FSxnPHeISdpi6I4B34q/F7gvVhsTB46ObbMP3OEYIfDCbbH9hAtLCkVxHX1aWmYLy+p//v92DjkiZTtPri+QEKboARvdCiqzRuU65Fc6uJ3BvSSa9jNrmQicsVTrvBjjsCrDsLUhceyK2ZwoMAGIwtc9uNkJ1U1Rp8m5xbWaHtJWSGLMRstlNbb2EYAyz4v1kvvzv4Mo6y4nRVMYasBMRmpt4qW2tA9MIbW0j
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB868673.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(5023799004)(18002099003)(11063799006)(261009223027099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021135927099003)(261021130227099003)(261022115727099003)(261028144727099003)(261021133027099003)(261102123227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?4Qu9lOdyyTqdw8Goz9yEQdJKAivuyX58//az4NTIJWGeRxBVZ+KZpK4VDt?=
 =?iso-8859-1?Q?SESQLbFrw0ae7SW3Sb7R7Kq2phPSMH04a0m+clDLd7p5B7L2WHeuG9VjOB?=
 =?iso-8859-1?Q?+ClvJiNy/83zSYkQCZGwXifE0jIA4Fu7pk7Ik/2ySnxAsZRSoXkAMOCRAG?=
 =?iso-8859-1?Q?klc5IQ5IqQMEGpM2wsMHrPosPC0VXMndjg/ASAYnTPr8nNYyWnMoneXBWO?=
 =?iso-8859-1?Q?/LEwVHeC+3Ww4M1oEQ8SojUlLAeKsAxn4xlQGAssVN3C6dRlEU8Zi/54DO?=
 =?iso-8859-1?Q?c/NtsUlRShdQcK40H8t6o9l1Hk5pYybFJECJgGMd0am/c5bNDqatlr9iHe?=
 =?iso-8859-1?Q?YD+Cik6rWycJLOqIIjuj0mFCC6nHF8sS3rATEHh0/QzF6h419AZrDpB7Kp?=
 =?iso-8859-1?Q?yrNKsZeGkBucmFlOMTwaKTTEJqU+xKmHEfX7zF1UNkDtBgPNy3mnrCAEom?=
 =?iso-8859-1?Q?m0QZdiKE5ExWQs0camwIZrOdRYaisMjtYUZIxM/geaINwgRFqyh4eIuguz?=
 =?iso-8859-1?Q?f4hfmX6tR+QXEuLEcJiUzJGjGNo6RzA8wZPrbTrq6zNQ0Xv6tUnah5MMh5?=
 =?iso-8859-1?Q?GFd9Lv25AFhWc9r0L6Xxl5qWPxlqSRmwEL1ezMvsnijWBGewrgYLi4vimZ?=
 =?iso-8859-1?Q?yFkFJgBvgTWRTcUz4Pe37oyz/XNrKZOYPcxBozEJLK0+22t0D7KLwn295+?=
 =?iso-8859-1?Q?yo+eDc8lFwreMr+Hwb6TdZQ1mMfdGgjaFrVlRpME2A5/gCOI91rt1mGxS/?=
 =?iso-8859-1?Q?iByxi2fV87PI4v/xeHvpQNc1SNsO9gNXsVp3GiOWPzGf7y2tYnN3WLAG7K?=
 =?iso-8859-1?Q?dhN3JoyozsHNstca6U+kkFX53ZKS0YbHi9gOYUuOFSehJ0vye1cpBsJtfS?=
 =?iso-8859-1?Q?Omdz615fhEEIN1EY/4H01zQiZh15NlrDQcMZpqyhKuk8Px4obHFPkUkCUo?=
 =?iso-8859-1?Q?Ujvl4zyooJyVCrEq8yISN+8JJN0NIeO0vrnsVI5cbZl5u1Bb5Wo7MBz6ay?=
 =?iso-8859-1?Q?iCDrrlBl8rmH1KyrTUjK0GaXCnHU/xqysJXEfsvpu2et8x/1bB+fenk4ro?=
 =?iso-8859-1?Q?JYAqECAC/XQ6RUbj+oFbXFNFlpCqvNBfauCRh/+BFJNGVY5aUMGTtQS9m9?=
 =?iso-8859-1?Q?FXwPov0l0Wb+vwZnlFMfT0tFQVjLK8gfWJ5FKRYkDUKilMq67HkqqgV87b?=
 =?iso-8859-1?Q?MzPv+ZBL97OwOcQTXv3wFYB+VqTjiKnob36jXzFJ2y7rlbSuRwDLJTZ0qW?=
 =?iso-8859-1?Q?fXSkVcV68ZFqVF1JWXxrSsgkyXBbxatejQChAPhgF+5PwY1fUSJJkIm9CA?=
 =?iso-8859-1?Q?u+HR3HTjTG4+T75x5x1vfdh76BXg/oEsUadi/Stq3wYulHsnTTLtlct2L4?=
 =?iso-8859-1?Q?rWntsVakOhiRzGYwIS21Aqplqlrp5ppdXbJoDAEJvYe/7QGJKw6rRY2E99?=
 =?iso-8859-1?Q?aWOZR+oFx+YOB7Fj6O4sPTSnxIWe4Q17yyH/Hicej0ZOANO+BFNVz/JiC7?=
 =?iso-8859-1?Q?ZAAHXY0w4L6HbUEZEhtEBoSQtrUyNk7bqqh+jVscf3yrvwHl4fe82cYve3?=
 =?iso-8859-1?Q?CdF4seA2BxezBQncDDEg/2u8kfDuvZZHbEXKR75Wc7VKZREOBRBhEZsvNh?=
 =?iso-8859-1?Q?o5ikwVh1SLSjtjiH1hjdexzAu7yOOys3UaxOa0J1wsVOyk1BSYB8cwtIOF?=
 =?iso-8859-1?Q?ETeG0PfNrLaq+EaSs9OuDjcKVXYHy5HXPfoxX01BTH3qTb9Foss68kqCXf?=
 =?iso-8859-1?Q?JcKVfyL/Rf7JfW+NNbvTVIsYMPm2Q/j4TS0X45dBRSbN/58spGd8EHcFxd?=
 =?iso-8859-1?Q?1/6J1AaJeavOrL8ZWXdb72NuepKDp+o=3D?=
X-Exchange-RoutingPolicyChecked: QCV/3ebhHGhE3KJ+K3pm48SBib1Bdn5PTOyquJqaeZxv/ChK3vqYzGe5bUbHhC5cvMIRhSg9RenO80x5dA780r3pgRyFtTtsvV51S+19CVXf/I1pmLQ189ugVlfCO+Q+s06ADi7J6AC4Q+dC9Uq1+kueKwng9dBV02xYEEdMj0MlqNqVUZKtjnDb8ttUNlcCIADPCUiqrk2snw0jmWQEMJJ569k33Dl+x/lh4oveRPZdFvbvR+qmXaG8RTDKsIodQJcPjkEq4AP7Qi4JGYcvIrTOuh4tx1CfDt3G0dD2+IM6J6AeTRTHaOjVJkP9BYo699ZNX1XXZ/iyEbWUSowbYQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 84d1e026-19be-4981-baa8-08df51466f91
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:05:07.2277 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F5pVYkSNF31FVkYvpJynMbgEtSJLBwGv6BxvweIeIALBKmpywWM67xfFj/QhL6IUWephu3czL95pzGm8Ipc/MZYSPLzqyfelubrIleePUu4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6676
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:56:43AM +0100, Björn Töpel wrote:
> xdp_build_skb_from_zc() gives the skb head the frame size of the XSk
> buffer, and the skb shared info takes the end of it. A device may fill
> a single-buffer XSk frame to its end, so a long packet overwrites the
> shared info of the new skb with packet data. With 2K chunks, no UMEM
> headroom and the default MTU, a 1514 byte frame that XDP passes on
> ice, idpf or gve needs 256 + 1514 + 320 = 2090 bytes and gets 2048.
> The sender controls up to 48 bytes of the shared info, its frag list
> among them. The last patch of this series lets multi-buffer pools and
> bpf_xdp_adjust_tail() reach the end of the frame as well.
> 
> The copies of the head and of the fragments also round the length up
> to 16 bytes, and read and write past the end of the data.
> 
> Size the head from the data, and copy the exact length. Heads larger
> than a page come from kmalloc, not the page pool.
> 
> Found again by an AI code review agent, and the 2K case by reading the
> code. Reproduced out of tree, with a test module and the AF_XDP
> page-pool RFC on fbnic in QEMU.
> 
> Reported-by: Clément Lecigne <clecigne@google.com>
> Link: https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.com/
> Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
> Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  net/core/xdp.c | 40 ++++++++++++++++++++++++++++------------
>  1 file changed, 28 insertions(+), 12 deletions(-)
> 
> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd649..33a6740b411f 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -709,7 +709,7 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>  		}
>  
>  		memcpy(page_address(page) + offset, skb_frag_address(frag),
> -		       LARGEST_ALIGN(len));
> +		       len);
>  		__skb_fill_page_desc_noacc(sinfo, i, page, offset, len);
>  
>  		tsize += truesize;
> @@ -723,6 +723,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>  	return true;
>  }
>  
> +static struct sk_buff *xdp_zc_alloc_head(struct page_pool *pp,
> +					 struct net_device *dev, u32 size)
> +{
> +	u32 truesize = SKB_HEAD_ALIGN(size);
> +	struct sk_buff *skb;
> +	void *data;
> +
> +	if (truesize > PAGE_SIZE)
> +		return __netdev_alloc_skb(dev, size, GFP_ATOMIC | __GFP_NOWARN);
> +
> +	data = page_pool_dev_alloc_va(pp, &truesize);
> +	if (unlikely(!data))
> +		return NULL;
> +
> +	skb = napi_build_skb(data, truesize);
> +	if (unlikely(!skb))
> +		page_pool_free_va(pp, data, true);
> +
> +	return skb;
> +}
> +
>  /**
>   * xdp_build_skb_from_zc - create an skb from XSk &xdp_buff
>   * @xdp: source XSk buff
> @@ -730,7 +751,8 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>   * Similar to xdp_build_skb_from_buff(), but for XSk frames. Allocate an skb
>   * head, new buffer for the head, copy the data and initialize the skb fields.
>   * If there are frags, allocate new buffers for them and copy.
> - * Buffers are allocated from the system percpu pools to try recycling them.
> + * Buffers are allocated from the system percpu pools to try recycling them,
> + * except a head that does not fit into a page.
>   * If new skb was built successfully, @xdp is returned to XSk pool's freelist.
>   * On error, it remains untouched and the caller must take care of this.
>   *
> @@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>   */
>  struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
>  {
> +	u32 size = xdp->data_end - xdp->data_hard_start;
>  	const struct xdp_rxq_info *rxq = xdp->rxq;
>  	u32 len = xdp->data_end - xdp->data_meta;
> -	u32 truesize = xdp->frame_sz;
>  	struct sk_buff *skb = NULL;
>  	struct page_pool *pp;
>  	int metalen;
> -	void *data;
>  
>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>  		return NULL;
>  
>  	local_lock_nested_bh(&system_page_pool.bh_lock);
>  	pp = this_cpu_read(system_page_pool.pool);
> -	data = page_pool_dev_alloc_va(pp, &truesize);
> -	if (unlikely(!data))
> -		goto out;
>  
> -	skb = napi_build_skb(data, truesize);
> -	if (unlikely(!skb)) {
> -		page_pool_free_va(pp, data, true);
> +	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
> +	if (unlikely(!skb))
>  		goto out;
> -	}
>  
>  	skb_mark_for_recycle(skb);
>  	skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
>  
> -	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
> +	memcpy(__skb_put(skb, len), xdp->data_meta, len);
>  
>  	metalen = xdp->data - xdp->data_meta;
>  	if (metalen > 0) {
> -- 
> 2.53.1-Meta
> 

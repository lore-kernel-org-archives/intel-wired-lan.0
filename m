Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010F8606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 11:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mnAS+z8a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eJzH4LfD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D01BB80F3A;
	Mon,  7 Dec 2026 11:49:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WFEMTC7oNBHQ; Mon,  7 Dec 2026 11:49:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E240A80DEC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644194;
	b=bBR2MF3XbU9S8BLbpBquiMqwCsqmpYbiLBWgivJiMUjETuuCT0lpuRA2WaKLcSZ+uS7v
	 RgZZL6kLqNc6qrcS++EhAwDF/hfGeBewxmePhe/OsPVZB9+y8xhdYjewcj+HosZlO9tDQ
	 SQqxTs78wGanMaUkHm7jycI3vdGO6w2RnHY2AK4P6NuiSl6RsfObf2K9kVo4LgcEvTqtc
	 wgYbP4oxUq6okaUAYx2cfNVc5hCL3PVGwqbB1+RV6f1v1elll6/Hwepv9FNWn1Sgt1dgY
	 zYlHbxq6Ah8rcAzYTFMwZPkVf2YKgc06zcP2lZYQgIHo+Gh0TO4aY8iHmZeVtDaWuJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:From:
	 Content-Language:CC:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=zyPshATTk8eMNnbC61kjCSe2L8EYy0scK7I2oxt0qOQ=;
	b=f10Mn97d9uOKRZmxqeetKRyHDeVtJQ3InbRfuPfwDhT8Q33kv/Y+0Sf15TY5qfYvdEc2
	 0EDoTokkqpTdGCcsBbRlAS6VY7h+wvRtV3SEKSqN2Jtre5NhIeiU7MTN3o5t8Wl7P2zW5
	 8GMvzkFQabhBGLVVCWtQYc8rX7FL0t2dwMgcExD+yUNGOZbQ88SG0Lwz8MlSs2SC67Hg3
	 xW8dS59wrQfmz9LDa29AY+Pmbc71xbDlXVqjWhWFtScm0jAn41xb4RDDFw7SPkQ4d3+XR
	 7rmQfl1kruLM3Aq9I7URGqUGOOL5qIYfIxDjF9BEYusXRfwG1+AI8iU75hs16w6BntA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796644193;
	bh=zyPshATTk8eMNnbC61kjCSe2L8EYy0scK7I2oxt0qOQ=;
	h=Date:Subject:To:References:From:CC:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mnAS+z8aODimjHIbtIRvXFX42RO3Ncn9wJA4sZkh91zxqdwNT2S5gaceuTFTUBTQn
	 aC6Yqp8LRaxzBk5iB4wyWgzxGXwbVDpKAE65RbUC27V3vA7+WUnqL37asM3UQdGwO3
	 CquavJdaQdG2j+Gv/cFyxHo4yZsgXHOpDMUeKaq6MAmqyr3J6nfJv0r6bMzQrcmu/M
	 mthITuEn5wWX4j/AD+R24Sc9JnZK4ri6p0lz/He34Hw/04Rtd1DmP04/PpPopGa8bg
	 w89tKIeDODmxnSwkNsge5Tn0Djn1epnHcwlIOYlNdVJJWQTIDUfg1gAgjDdf3g8kqP
	 4NH44vTKeJ/Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E240A80DEC;
	Mon,  7 Dec 2026 11:49:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B2126D36
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:49:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98A564043F
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:49:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WpSoDs3HfJc2 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 11:49:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FAAD4046C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=eJzH4LfD
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6FAAD4046C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 11:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796644192; x=1828180192;
 h=message-id:date:subject:to:references:from:cc:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=zyPshATTk8eMNnbC61kjCSe2L8EYy0scK7I2oxt0qOQ=;
 b=eJzH4LfDcE+VkCsaHzqlzcei/TQOHS4/lqJdoDjqSr6R3DiaGJRFd3V9
 FU4X0Z+Rp+2c43/zoQW5yEosZTMYs2Tbh4yzyosDka6CpJu+d37ta71RQ
 eczbpSheTfxPQqlwl7rDvgMdVMMVl3cbITsQ/01tX2eX8Dz1nc6JWkOQo
 NYmF+3SB6MsiZr9cOtQ62oAX/nGPtwVQdQOrHI5OEBESbQHKB8S3+vFCr
 DaacSguYsohD8lnr+ebZ/741o2RNgykfrPZcnC6UChRxQNTTBw5cuSck4
 Zr6Ha4yi1g/evBk1sikJXTgGtTbRBCXHBsNMIfU4szGwoEIyvNdN+aCjp w==;
X-CSE-ConnectionGUID: OKPs9q4oQ0iBHmWUJHunYg==
X-CSE-MsgGUID: UcVhaJGiQZqgm4HBe+tWoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5529593"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5529593"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:49:51 -0800
X-CSE-ConnectionGUID: /rt6OlsySu+/G4QkLSmlTQ==
X-CSE-MsgGUID: gkTO221wSBOthwLAArNK1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15212507"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 03:49:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:49:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 03:49:49 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:49:48 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by CH3PR11MB8096.namprd11.prod.outlook.com (2603:10b6:610:155::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 11:49:46 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:49:46 +0000
Message-ID: <04a0d8f1-eb60-43c3-b423-4f20036dbc89@intel.com>
Date: Mon, 7 Dec 2026 12:56:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH, net,
 v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
To: lirongqing <lirongqing@baidu.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
 <david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
 <netdev@vger.kernel.org>
References: <20261203081338.2175-1-lirongqing@baidu.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
CC: <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::8) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|CH3PR11MB8096:EE_
X-MS-Office365-Filtering-Correlation-Id: c5d46b95-c0b7-4540-851c-08df5458309b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|10067099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: WFRJa0RsketyQB7TI1e/v8O+GFYe1LPGWPUEnFGPXvne4pvpQGcjdnURjYW2wdf5shkHEA2p3E0/effpNJUxP6gyTw2ntP07uW7Zb1GG7DGRgJlg9jmyT8H71/v/+jOEE8TQyMLNNAk5Ym5d90v5zf/KfXFB4dD/vPjIQG2YeoFEiBFgoQaPDeT1yAIpbskDbR1KrMpB0vAqK8Y3wqSAp9SJAllNiMCdSodjavs6zu7YF49NlgdBTqaug2x3DGuAsEsX6ArkOut2LzTSQrbTPWHzB311B68EaqvwX4ntvBZXo7reg6md/NGbOFMEHU+zprT3i9tQ5fLps4xrj8oC5GDWj/otH2Mihw1uCuiNT6dLUVMdfE31cnEjI9kQjyjKRz15U/KsdF+tKxlZQjvfAuIzaVfCUR7CmAd/WbaBoYgyDUtsEG/dKQFYIbwZifUN3t9xgBCZdOooF1BJK/RPRoeA1rYfp7snUhFfDDc6pjxHzAg0PSxci28l1wWewoXC6f7SuxBIgMhjSZjjA0g00RCXSbirQeKyVU0BIJYGAdcIPTnBK9gX4Ejm5DN+2ae7vDMXh3S3SNszdW/jLeyNdKZOTIs8iOV7qUcr07E24mDhoKuamOj0UYLw900pR8JBMk0PupvLCPlT967/QPJzTi2w/BsonLM0926Dbkth+G9iQ4P8gjKt31NlREap+8TgXd/LcdE5gZqMXZfWF/X2YA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUtXd255WUhjbWJIb2VvdnI1bS93WGt3aDJSZVYrdThWREo2aVVsWGdicnVE?=
 =?utf-8?B?REZBelNOOU5xRjFvc1hQRnR5UGJHQjI2MWlBSmVFU3lPaDBkRElNelp1NTlQ?=
 =?utf-8?B?U25mRzVMcnpNRGVTT3BtNlU5YzNSY3UyUjRCVXZIVy9zb0h2alBpRmNIMk4r?=
 =?utf-8?B?OG1Oa3E4QzVLTTVReWxSSk8yT0JOa0YzS3lkcnVuTzVxdXRSUk5FQjNwZzhk?=
 =?utf-8?B?S1AvWlZ0bCtqY0loVTdzOGpSVVRTdTdYcmpJUUR5RHNlanpQRVUyT2krVmRS?=
 =?utf-8?B?c2tsVURtLzNSV2JMcmJpOFBFdVdZYkdXOWhrcGc3T0pRakpzbjJnV2xCMmNm?=
 =?utf-8?B?YktnZlpOelhiNnVZSHhYUElVM2NzQjk1OGNFejh1bDJMMC9nVlNPT3NycEdN?=
 =?utf-8?B?OEFnajFkVUo3WDNPcTVzMnpBWG9SeWd3Y1gzNnNlUnNBUGUxWk5yOHBtcWg4?=
 =?utf-8?B?L25ITHpKS2dGS0FwUnJGNlhQVFlKN0gvaHFnVS9GeHZrYXZIWGFFdkZGVHFu?=
 =?utf-8?B?QnNSQ0lrK1hNR05QeFBmcm1vdy92blQ4bkhxd0xMdUZCcytzTXdHVTZ1ZnBG?=
 =?utf-8?B?NGZ5ZUNtY2w0V3FuNi9RMzJZV0U0cWpRRzJsaXpsY1paMzRVd2xuWGtCZTBD?=
 =?utf-8?B?YlV6Qk8vUWs5TXJzSXQwaE5jUGtBNVhYVGZqbXZKWTR6eFpEakc5OUl4NzZX?=
 =?utf-8?B?bk5uSlR0TlAzVFJOaEZ4U1ZyVTZHNzNwOTdKd2lqL0JFbEdxbVVkTm1RVzFu?=
 =?utf-8?B?ZnNqdVZNRTcvamMxdWJZM1pMNi95aG1hYlhwQ3paV21lVThjb3crNHh4elpG?=
 =?utf-8?B?YkM3MERJZ2Zzb1E0OTdPWVJ1VkFhWnNVcFUvVVZHSStDTVJrKzJSNlBYVDl1?=
 =?utf-8?B?ZWVCSURQVmVvVEdQN1d1L1JHeVFUaXYweGxlTkRHNmRWbkN6WGRWMTFVZjNY?=
 =?utf-8?B?b0RidnowN1RRK09rV3lUcmNjWW5SUDd2d1pZNjk0M1MxN0owdUU0N3RxNEY1?=
 =?utf-8?B?dVF1Mm93dHREczE3Qm02SGJNTURmbUxESyt1NzJQZnZEMGFrc003QjBWYW5u?=
 =?utf-8?B?L0J2UTNHc2RyTkVwb2tTUW9OREVLejE3THVtZkQ0UC83clp0Um5SL3RaNU0v?=
 =?utf-8?B?UnIrZ3Q0dVQxbXBNTEk3b2gva1pFNmhRMk5uczBIbnV6bFZHcVRFV0piT2xt?=
 =?utf-8?B?em5sTVMyUmRRWCs3aTF4cDRIYXIzbS9WNmR0MWhycTIyQW9iRitQNFlKdVpF?=
 =?utf-8?B?eEliQWlFMkxUeGJQZlU2VlUvUGtma05lTWJ4RzdVVjk0R2hpamlnQkRCRUxZ?=
 =?utf-8?B?YTQ2ZVhlbHJIT1p6ckpkQWRjUG0vSVJTWFYraDRuMFMzR1crWXdIcmVOMVBo?=
 =?utf-8?B?b0tVTDlXMldEa0RMMGZRVnFlY1NyMUNZUVlVLzlzVkFnVERCSGlPTk9CeUVy?=
 =?utf-8?B?VWtvcHBJczFlZ0RFTVdDQ1BadmZlV0xyWjljdGhNdTQ2T29SdytuQlZGNGI5?=
 =?utf-8?B?dXh0OFdvS21yMldHaGV1TVFZazFBb3F3S3E1SE9uQjFOREU4MjVyYnkwNjdP?=
 =?utf-8?B?UlNUSVdmZ1dKc3dvRThjUTdXZmFZSXA3YWdnU0xJSkU2bzBXQU5IRldEZmxa?=
 =?utf-8?B?OWpJMUYrbVFXSzYyeVRSVG9zblpoeldlRC9jRmZYZ0ZTS3lhTUZxQVFyME15?=
 =?utf-8?B?ZlRZZjNpcUx6VGljMGpqUUc5MGVGd2dHY04ya2JLSkhEUlFVc3V2aFRQd0Y2?=
 =?utf-8?B?M2N1ZjlYQTRJQklHWVpnWHU3MXhPL2FIYTMvVVJuQW03a1g4UkJoTnpXMjE2?=
 =?utf-8?B?ZjFVNEpXWWZUVldPUGNWMEt0dUUrNExnVE1SZjVRMk1yNjViTWlsVWZYNkxm?=
 =?utf-8?B?MEdIa2RpRFRRVUQ2bFUyaUR3QzFNMy9JYURDWU1xQmpabFVTYm1TVHFIWjJE?=
 =?utf-8?B?VnBUYVZ4TmVaY1VTN0syd2E4YWcxMS9UZkNRdEtnNkF0ZGNwUjRsM1Z1eTR3?=
 =?utf-8?B?VFU2SFR2ejBsZDJ6RWFSVnNwbDZZTXdmY0JHNTlWNnhBQXYxdys2dC93UVEr?=
 =?utf-8?B?SDhucXQxaWNjS0ZjRThQTGdjTytuK0FobDNHTU1BTk1qZWY0MGN6bTVmV3po?=
 =?utf-8?B?UUZpZkp3WiszK0Q3WmRBNGNsWGJWSEZqd1gxOFJHMmdEc1VtTFlKZXErbEJF?=
 =?utf-8?B?U0J3bnZXN2thMzhjejJJTnZNMjF4cE9PL2p4ZzllcUF6ejlsQll0d0dhTWZ1?=
 =?utf-8?B?U3NWc0prTGRzckt2Wlhsd1QwVTl5c0RLaE1oMkF3Vno0T0MxeWRXYVJvVlRJ?=
 =?utf-8?B?WjJ2ekxLQ3YwS2s5UG1aTVZEMkxBajVqQmxQcWFXSmkyTHBSL0pENHovNCtD?=
 =?utf-8?Q?qEfWaMOyHbn4JiWA=3D?=
X-Exchange-RoutingPolicyChecked: V+KoVUsHkMJx7wPZQM9mw21JGrx4kNQK5/+WuB3Hdo7YfVrX/6KiEBJoZhYCQRuGNJXZCXShgtw8TdwSAUmh9Zk/3CpS5CyXRWPJabijnUpdCJFT3QQorks2B54/8ym/uuI6Wql5K5nUk04Y6cchmreioVyGBzK4XCJtqbWxFFjQ9CjlCRWQ28xEghLo81rXyaO29zhuSLZ2nMNbpAVNVPnukcB1FeJnmpyhMPgcJX62Pp0Rx2FRxDuOwgVg4GRLbFFawXQbF2xCesA0rfd18FK3zhPm5XXG6gJo/ruYmwivi/SuZr+bqvercwsg2ADIY+c+D6CCbeBjQwjCPp3F5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: c5d46b95-c0b7-4540-851c-08df5458309b
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:49:46.1574 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 86fdUd2VI4f94BICLezOXbZ0CPQ4hA/BDT1A6KScHraz1LJEUQ8odm4dwWTqS6zQyDwTabA414pjgNfK3178Bh1kWU6D7YkcBogi5hlyeW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8096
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 9:13 AM, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
> 
> Keep ndlist local to the block that actually needs it and build, use and
> destroy it there. This removes the need to initialize a list head that
> the primary path never touches.
> 
> Found by code review and compile-tested only
> 
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
> Diff with v1: move ndlist to the needed block

thank you for applying Dave's feedback

Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

> 
>   drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17de..8f78380 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -2699,7 +2699,6 @@ void ice_deinit_lag(struct ice_pf *pf)
>    */
>   void ice_lag_rebuild(struct ice_pf *pf)
>   {
> -	struct ice_lag_netdev_list ndlist;
>   	struct ice_lag *lag, *prim_lag;
>   	u8 act_port, loc_port;
>   
> @@ -2712,8 +2711,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
>   	if (lag->primary) {
>   		prim_lag = lag;
>   	} else {
> +		struct ice_lag_netdev_list ndlist;
> +
>   		ice_lag_build_netdev_list(lag, &ndlist);
>   		prim_lag = ice_lag_find_primary(lag);
> +		ice_lag_destroy_netdev_list(lag, &ndlist);
>   	}
>   
>   	if (!prim_lag) {
> @@ -2746,7 +2748,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
>   
>   	ice_clear_rdma_cap(pf);
>   lag_rebuild_out:
> -	ice_lag_destroy_netdev_list(lag, &ndlist);
>   	mutex_unlock(&pf->lag_mutex);
>   }
>   


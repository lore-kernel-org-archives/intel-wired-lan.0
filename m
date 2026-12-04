Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E057B606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 12:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OpQEIEKx;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gPB1YSF5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7A7E40E3A;
	Fri,  4 Dec 2026 12:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PAz4h2a24s6l; Fri,  4 Dec 2026 12:49:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D60F640E3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796388583;
	b=MDX5Y10g/JNagRH6GKjKoatz3J0uJYRPW5KgPc5sgamNDm1ZMrrI81QrTPFsKSDPzkrh
	 ruho/qfDEt3jrUYOi+EWqp8yNIR7+RXJbviZ7WfrfPUoLmQl/yBgkkBnkjRxFc8/foAog
	 0mcZ1uT3M1hfFZ8hrv8x5a/Cp2pqPXAFkJp9doCNtkEy4Xgx67CVZP8Qtb5WtHPsSRZyh
	 qX4CaBhxAtfF3NHe7GITYq96Ku0teB3t6xVbcDoT7pJdHIBdn51uH1MG0sCDS8d5G4dRh
	 OFT8rAPcA/lTgjh3Xx5Ro4E7ujOGHhQV10fIfBkTwaACPpGqRD8u0vM7Yi38VaQGK2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796388583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
	b=KdzAOAwelZugxzRaXK3UqC+nxvRZOTiR5CFu2Ne/3PrD8DNHBQz57Qn89/48jOWGadsu
	 S2llaHQLJbCDwR55DT7In9w21BwIstX7gNl0h2XbNA0r6GHS3nYJEDa2jVQtksE5IeCH0
	 yMWeTA+6X+EROMvJniulSlLA3kUFdGsgZxbkP26oo/R60KVQumvlJ/SiDw8IzevHjZRO4
	 rBzwyDvVgU6vEmWcJ6YS/hbNfImy6SOrdLjc+v3W199QKrAjCOncALvYsVmoNFLduUnpG
	 HHvYAZLWpjf/UBWLx+qeCj9e0bgqHoBBwlD9M+usrFzfpSr2xxdG8C0VXeAnKVAAsEg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796388583;
	bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OpQEIEKxMu44AByy4lSTvWV9KoR9qE5X3YE1Zod9KhryHKcPm9u7qvVBZF8ibsey2
	 2DdBRhuIiPUdl5Vt9FQdHMlebyDzF5tKuk6EqaztLQvnbnaYHqbNd13V0usRMJIQ5Y
	 SGu3OQE5KJSWrivKxixHuFWDN6ktmy1OWUhWUj/aiLTWXDgIe9imTlgHNtb6rgwhGN
	 hMxbcThz+pKYAE0jkSgK7ndTvO25tmnZfHh+qDStV34LVGtxJ8Y8E5NZ2GfxpONiv7
	 wjYBVUv3jNz277r0c1d/VNqlEzZmP8WV0BfKZjm2F1wVPfi+K0w79IaVr3TssUYQ64
	 hUJQr/TmOysIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D60F640E3C;
	Fri,  4 Dec 2026 12:49:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DFDAB120
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:49:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D185184726
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:49:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 21FqRc2Te7-h for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 12:49:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C22B08125F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=gPB1YSF5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C22B08125F
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796388581; x=1827924581;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=slF2IvgmfOoaDY7i13BsEYxjZALvPH9Lr5mil4BMWMo=;
 b=gPB1YSF5aTcgvsMf7MF/BogOoqxCZLEPP5RMzMzZcsnP2cZh7MT5RX4D
 S5ewvsBVQXAIR5fsaarEatlJRxHS1tEL4Da7e+Sl5mDe6jF5zd2bPVHJJ
 N9rn55c5TEaM10rwxZs/lqn/rf55EnvlvrU5LD5U2kIrVEwAhSvKK8H48
 1Ka3xV00z0Xg+mwCgJos6a+6D526xzEVsToD9If/MERGFxZnIc5Bc8uUZ
 iON2B4A2u1uykpT2sXEiiudswMzHPkThqcI9NShFVxWROnlpaPvFAyckM
 UzCfxqYW0Vb28sElIkd+sUHxbLOwuYv4Itpk20Ceb5t2dcstWaZz1n5/h Q==;
X-CSE-ConnectionGUID: kn/zURwfQ/+rOfOMskNHjw==
X-CSE-MsgGUID: PzFJ9d0lRDG57ub7EqTSog==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5375436"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5375436"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:49:39 -0800
X-CSE-ConnectionGUID: eunHm78FTKCWuPSwSrUxIg==
X-CSE-MsgGUID: wtBj2JcZRCSj84ElY+DorA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14277654"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:49:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:49:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:49:38 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:49:37 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by CO1PR11MB5041.namprd11.prod.outlook.com (2603:10b6:303:90::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 12:49:34 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:49:34 +0000
Message-ID: <b22d244b-8494-44ef-b4c3-b937622970b0@intel.com>
Date: Fri, 4 Dec 2026 13:49:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/3] devlink: make room for many nested instances in a
 dev message
To: <netdev-bot+sashiko@kernel.org>, <jiri@resnulli.us>
CC: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
 <donald.hunter@gmail.com>, <intel-wired-lan@lists.osuosl.org>,
 <anthony.l.nguyen@intel.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>,
 <poros@redhat.com>
References: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
 <179630471718.3146.7791163240760595954@kernel.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <179630471718.3146.7791163240760595954@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0122.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::26) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|CO1PR11MB5041:EE_
X-MS-Office365-Filtering-Correlation-Id: 1dc3518d-9485-45bb-8b2c-08df52050c58
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: hMkDgbVbwxhKDyT/y711MD1ykGX8uV0Is08EYf0gaBW0BM8C6G24jWjk1jVNzM7a9/RB8HHoFDEsjQ7eaORqqRnzoztqh9ZgH6TPvSWwUa4j97FlsjOLMNntE5MwLbVkxw3QbPKQj+V6SZcwVy/zUZRxJvZOWkPas4f3niEB/lCS4H30xygpG/EpGU0lDeAqkGqKmGdRLxcyJ+RHpkt/p7PTOIfKWgWJQA2LI3jRNXlyqiDryDCF+HsDxsavq+vGfdzPwEntUadd3Ibpv2MbpgtW8FsqZQd31kBzTICSxQkDVRfH3xHGJ+2YBkbw4/w2+3dO2kJUVCfWFzQBOjJk26I2Nm4xD1jZI+GXo2g/ZljJHxxAxOBX9nDGp0bg7E34EHbgC6aDHG2DWkjB5UhKZnIp5zzHsKrTdnF3nRJmONTGRbfulmpF2S1dReGfryixNoczT7OLXGBr/Fal56bEkhOMPXbaedcpQ/yaONqbO8PHAFSaKGyICPrTMUhmVy3z2o7kzIK+RyH52PJJfJzaTTFVl6NYyDYzrOvMuKiSkENlwAyoB3WFYLeLlinJMI75f+w6QdzKnGpDTw33FmTu/o6uc2jLhxSPcwsjmHLs3uf59lufNyv5PULymsArTQvbcHVns0KcX8+koEh4C8dqbFbOYRdooNZ5QEgBjAVRrUQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUt1QXd6WmN2L3VaL1pDR2JhalRIeDZGRFd0UFVFdjdyODhqemVaeEZqQ3lJ?=
 =?utf-8?B?MkY2T0xYZHJyMTdJQ2RaekZSZ044Q2pMWkVXUGx2R1dpdkxaRjRkZGRFZ2R2?=
 =?utf-8?B?N2hLaGdIUW42OFR5ZU9obXZPaitMR0hKajlpTXdpYldpR3VlMC8xKzVZdnFk?=
 =?utf-8?B?VlI3dDkvYnRMUGtpWmk0bi82V1VndTNXai83ckdhUXZmdDFMN25ZVEVwVEZK?=
 =?utf-8?B?ZlpUdXdEN2RhWlFwcmw2QklLQWRObWp1UG41Z1JyZE03MmdyRnY2MHkzdFJo?=
 =?utf-8?B?ak0rcjVNQXNHWlAwT2F2bWN6MlMvNERHaDQwNnhkdHJ5Vk9VVDVmWndzdFRG?=
 =?utf-8?B?TDlRVzQ3QzdCUm5XNHBMRDBMOTNma0VMWkVjYVJJa2s4U2gzT21TZnVTSFdX?=
 =?utf-8?B?VVlFSWNESnlQbCtwaVpMa2IwU29DNDVId0ZZTE5Kc0xMYjRibTViaUlia2Y4?=
 =?utf-8?B?dUY0YnlFUFdNY2hjSXQ0UkZ0V1IyWlRQbUM2amg1eDdtK2Q2TzBzdEF6Z05u?=
 =?utf-8?B?MmJHQW1BeTFLTThGWkxhMnJTdmhZWU03cFdoQjZLWUFmdXF1VVFiS3BzMmVJ?=
 =?utf-8?B?SXYvWnRMSVFXekJPMHp4dUQ3YW16Tm1vMDBxRm5BODlLVzI4MHF5Vi9TYkhZ?=
 =?utf-8?B?Qlk3cU9jcXpwMUExL2lQV1loZGIrMk1kbHBVRDdDcHk1RzFMTXNYMG54Q1BM?=
 =?utf-8?B?RWhDWkFvOHRxWUErREo0OHdMQk00TGZDQ0VGQUl1ODRWS1RsMUw4a3R6ZzhY?=
 =?utf-8?B?OW1qTlBieGtON0JCWldsRHBQZlJCMVc1TmREQUx6Y0VjY3phcUFwSWZ3RDhq?=
 =?utf-8?B?SWEwWHA3SjdFR1FRKzJnSnRBb2hNOHFPazZnanZYOVRHVzhFRkJGcXp6ZVEr?=
 =?utf-8?B?M1E5YXYwZUo3NjIybEMySzlaR3JMU3lKMjNYOHNrQWlGdXY5VURNZnJSbDR4?=
 =?utf-8?B?NmVVb0NDbXVOZ2Zob0VRekpiTGxmWGFHZWw2WndmMHZubkR6L29JeUQ2LzZQ?=
 =?utf-8?B?RzRnTnkwOVlrcGF6SHA1SlJYTGJhMEhjdk8vM1c1VTFYT2FkRG9EZW5kOG9E?=
 =?utf-8?B?R1Fqc3dYaitPQWFZYVZtSnBzMUw3OTZTMEI3aThJenFTRFVWRk1oR01yZTRp?=
 =?utf-8?B?NU81WGZ4Y1ZmTjZwNDZxMzZjTXJMckNkSE5GekZvN2F5VlJNN0xkQWNJTWNy?=
 =?utf-8?B?WEg4RmVzaGtTL2hRNHJpamdFYy9aY2xmZE1RS1lDQVhWQW5MazRXL0QweGF3?=
 =?utf-8?B?L2tpQ3FmZmJvY1lxVEtVMEozT1NoTnFkY2x1bENvSm1zaEtZZHZqV3VoWitI?=
 =?utf-8?B?OEMwNk9aSkUyWUcrY2l6d3R4QzJvTTZNNWFWV2t5KytpSUxoUTVjNzVsek52?=
 =?utf-8?B?bFRSVGNKenNoa3QzRjdjRGxpQ1hBdFIvbGdFOVBDUUFHTVpxUmhTSStVMzVh?=
 =?utf-8?B?cG1BcWFHL1lob1BILzlEZi9pcnFRMkJtc1JKeDdxMTFYeFVCV0s1N3Aza0Q2?=
 =?utf-8?B?VmVNNllQR1FjT0ZyM0RmaDlLWVN1ZmxvWDAyajVRZlU1SDA5M0JnMFNWajBs?=
 =?utf-8?B?WnEzY2FXQzZJejRWMjV0U0JjZnpKYzZ0Z0d6QjlUSzNMZzBEZUZiWlJlaU5t?=
 =?utf-8?B?SzBRb1hiRkJnbEVjWWhoeUkvcU9HYmFMQnAwUnBrVEs5dzVkTHRQd0YyT3dx?=
 =?utf-8?B?NnlGRk9HcjRkbFJycWJYN3p6R1BwTUIvOENvVTBzaFFUVjFOdUVSbDgrWE55?=
 =?utf-8?B?QVJLV2tNSHJ2eWdoRVNiV1VET3RCUjdHUzkwUkpkalJSeG11dkhobk5hNHhk?=
 =?utf-8?B?NUhSKzZWU2NLVURVRW9qNkhIWUhQd1E4YmlMbkpzenkxWGR2cmdtVThjU0VW?=
 =?utf-8?B?MnRnM0xnR0M3WER3QlpOcTZneW5OSmluVjVENGhkNHRkRURzUXh6LzVjWUFB?=
 =?utf-8?B?SCtUWFN3SnNndk1lVUdYNjFkdGxsSTRYcUdoZW8wbVFhSGJVWmFRb0YwaGpZ?=
 =?utf-8?B?M3JzQVF5dDJ3dHlyZ1l3M3diNmRHNlFhR1ZJckg5Z3lFQ3VlTTRma2dRVHJL?=
 =?utf-8?B?cWNXcWdWYVhobkpvdnZCUGRyejVXbnhJWGV0c2dMam15REhSWHQzR3pvZnN2?=
 =?utf-8?B?NlVyTk1mUnZUaXlwTWNtdkVkd2c2MDYyN0lOY0VPNjAranRyeVprODZPc29l?=
 =?utf-8?B?NlBNRDVpaGUxSE1FaU1nK1hza0NYLzkwdm9lYnNvRllJczFuaVcrL1N4N2M2?=
 =?utf-8?B?NG5jYlNyeUd6SGxZWTk3eFpZVGY4NDVnT1g1RSs5K2JYZGhMRTNWZjh0RWZ0?=
 =?utf-8?B?dG5rV3dMa1l1aGpiZlZhL1dOaVZTKy9sbkF2VWorZ1c5V3JUSFVtS2dxVysw?=
 =?utf-8?Q?0gJq4fSha5u0icac=3D?=
X-Exchange-RoutingPolicyChecked: Q62KZZZp9+jpk4CVoIt7Z+GPvEFU0EdemnhMsiGo5LqDeLWZ0VKoIjynWELVoOsvj8USv7oShVFeqpe931qKzZQmiBHnS3M3TSuI3EISrXX80BaoINa05blomRSH+X2tUztTbpM+KLUzhbl24CdRED36bba6++bgBjaHyn8qHUGqXEfVfkz9RIqcQzIxobOnf4jOWxMuBau4LhF+s3WrhFmvjeuIvAis95lFAEjpYdxTfc5mcyLj1AwRETib5UJFCRfCZ2L+CZv9ZDWp6mrTaE75hY8VyFDeqhAasY2PBWUp8RZTBhyQ+wM9z/lzpy1W+zb3kRLOSTARkofOB2xFBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dc3518d-9485-45bb-8b2c-08df52050c58
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:49:34.6410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0+ONhUfd1an22abnboIcrrpof/nRU+Gz6B7omBvyGwDeI7+8Fpatm0PzWk2kTG7sYRsAd8seNJjhbQvgmdlS2c9tQZVcXStwwuoQFP1gzI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5041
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> [Severity: Medium]
> Can this make "devlink dev show" fail for readers with a page-sized
> buffer, in setups where it worked before this patch?

Only in a narrow range, when the estimate for the biggest instance is
over a page but its real message is not, roughly 65-85 nested instances.

But adaptive (or just increased) sizing should be added to iproute2
anyway, I plan to add it there alongside my other changes coming from my
XLVF series.

> devlink->index is a u32, so it gets a 4 byte payload.

still we put it in 8 bytes on the wire, so I went with sizeof(u64)

> devlink_nl_put_nested_handle() only adds the netns id when the netns
> differs.

this is the only not needed excess (8B per same-netns handle), but we
get simpler code (one if less), not sure if it is worth changing just
for that

> Given the Closes: tag, should the commit message say that iproute2 still
> can't show these setups?

it already does

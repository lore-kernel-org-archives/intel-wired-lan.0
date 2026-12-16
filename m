Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42002606A324
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 21:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XDdQIdpa;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJqc3Rhm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20576820D0;
	Wed, 16 Dec 2026 21:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nNm1Aur0P8Vf; Wed, 16 Dec 2026 21:23:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5132182101
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797456203;
	b=XxR4v8JcAKBsA1uye+6TtUP6I3AUIYzuINhmQVKJYsAGB4Efz3sTWxYXC++FLV2hUnno
	 yC4zpztGqYQ+ZW1EjtaJ+tELE+9Ticz3b5y6JQG89Tzti3Op9dGpLOhNn0vLVipSsau39
	 I2ZvuAyerDy6vBO8Q5rim7nP8XtfnDyEbcPuhj03cNsBmVyySihh4DdGYjjAmJHUjs9ta
	 8c4QDXldlFvW7sl7JBf9r10s3+HRSWymfj1YNP6ZwRw0GQQ2LP172oB+uzd90UgZ8J22P
	 p4d2xLc0D9rSnwieSTlrLzUIP19lbTv0Mbv+FhGNCstV/1pSjdRpbe61oMSXHByrPOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797456203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=oaXSgZdqev0SvQH7fo0V/3SL4X9PWfERMYjjieUdVJs=;
	b=YOI0nE7gibOAty14CkhPcqLI6MGFp2UOqsytTGdS1ak2F7Jkla/EFBSDOJJyh4kksL56
	 RtRxFVN1o4arXcRY2cNtIoABVMlpdvj9Pr3GjmdyfknxlAR9tQxUnhbeEARNz4eApqqfp
	 AAg566cfRGwVD+ISvfFOR77dy+OWfzNpy0zy569FLlfel+J5TEUc11rGGS8DB1aB1/bfS
	 qSBo9Wnuer2BLaSNYjLmXLQxESXqn5AY/nA8vTuuxk3npSZhjLQbbhaKBoBVquJ2/S1zi
	 8K0okZ37VCDoo8m7XVi1f2nGBVndiF1O7WTfh0VTrKebewJAoquz05X+m4QpjOlBYKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797456203;
	bh=oaXSgZdqev0SvQH7fo0V/3SL4X9PWfERMYjjieUdVJs=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XDdQIdpaf4iX2fvsTS891oX76Wb8uqQ331+ckNJjS2jRt0ac62xqee4kGolXrFQ7H
	 8Yl5UXdYfNAB4M53D3kLzkfxilJ/z4RIJvNW0+//C/f4EmGzawHPUrat859qzhxa6d
	 Zo00z+rAU3d23IslMSS879CdMItd7rdm2Ct/9/O4m1BYDS/TVCSZgr08Slc8F6V2xQ
	 AT+qDYRS4to8NO/G+z3aqCyPsiRTL7UtLinT5gzMpc0qsn1/7BT6/GN1Lc1+Z7B37k
	 Ay1QiI2RgqR9Qd9PJffjUQJli85IsJ2Lg6LGFZOO24gdB90tU6DnZ5pVa9B3QKYGYG
	 IcpY5DmMHeLMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5132182101;
	Wed, 16 Dec 2026 21:23:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 506E225C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:23:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E62D60B56
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I0FpJV_UXDSJ for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 21:23:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7789A60B36
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=hJqc3Rhm
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7789A60B36
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797456202; x=1828992202;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=oaXSgZdqev0SvQH7fo0V/3SL4X9PWfERMYjjieUdVJs=;
 b=hJqc3Rhm7QFf0mY46oYZUAPMTcrQL/u4JiFRgARsZaVGtGoNWdmqGkBO
 JuGTkx0KW3iL/Y5w1ztmu7qT8wTMjsvHmzelMt5cA9i99mFTMGaIxPdqT
 +RYpqLi6W4BxtpqomcvASYdzCE+BVmn7re/892iEHvzUIv3l6xub4E4xJ
 37ZMxVZE1bVtzjS4BWaii3NWEP6d0ZXDE3IDQssmyb3kYb62VCCpBNiPq
 uVLJ6yygFSFh/UEC0U9oJWUIVVq/KNe8tc42A39m1xubPS551rZalJZqA
 qBmLrDxxODA3vsf8STyF45UNFol2q23i/gGNpflwsC0TYSufWjkGXkQif Q==;
X-CSE-ConnectionGUID: bwXd0OrKRCqydX0OZWlykw==
X-CSE-MsgGUID: nLqnd7VORt6oKDXaiG5F3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6572804"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6572804"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:23:21 -0800
X-CSE-ConnectionGUID: x873fvPRRLqliBW9Zqt+Ng==
X-CSE-MsgGUID: US4LooaiTPiSljRzT2IQGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18164406"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:23:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:23:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 13:23:19 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.4) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:23:18 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by DS0PR11MB8183.namprd11.prod.outlook.com (2603:10b6:8:161::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 21:23:11 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 21:23:10 +0000
Message-ID: <2158c0c6-5703-4962-961b-7a20f877e575@intel.com>
Date: Wed, 16 Dec 2026 13:23:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/5] ice: add PF to PTP port list only after
 initializing
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Intel Wired LAN
 <intel-wired-lan@lists.osuosl.org>
References: <20261214-jk-e825-e830-timecounter-v5-0-04afed17f504@intel.com>
 <20261214-jk-e825-e830-timecounter-v5-2-04afed17f504@intel.com>
 <sashiko-outbox-269716@kernel.org>
 <2f5ef9fd-766c-47a5-a3d8-3004763e9366@intel.com>
 <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
Content-Language: en-US
From: Jacob Keller <jacob.e.keller@intel.com>
In-Reply-To: <8e0d7e81-de5d-4239-9e6c-68688ee85522@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P222CA0005.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::10) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|DS0PR11MB8183:EE_
X-MS-Office365-Filtering-Correlation-Id: 76339847-b98a-4a92-c7b4-08df5bbac932
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|4143699003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: hxrEokVr/ZTe2pCoqkSok0WE1PX7y6LUjul409sP4sy7fdLabVX3FP2rrT5ZroPmrLSeZykIQ6t8sbDa2r8gT5pkNEbr/yblw3RmPKD1mmDhIx2a0DlnjTn+8U9T4ZdDH+fsS4lPOEE77sSjltoW9v0PCUiyWqYlEs3ehVHCPWQltx3+rHX6ytmasSIQKh98M1NwPoycx4+29okRI/ut6mG2AwkQE6cle/GtaatHVmHx52OJT+sManDw7sT52j9C8ACHrXgm9bO+vECoguz1AN+Vm5Qxe6XeuHNemGLEXKYFw/umTVXOjsRg0KaZgN1MWHct7yO44LK+ftB4kjbDTN1uWVlS+OyxhHEEYvzNAOIaWBrLSdDagYT3LljO6UWxH1UB6VZ/ijA/sU1XSixQIM9yymuT3rmOHY7P2NZP/g9zGzmLrFup4OYJn/++F22+KpdO78nvxBtFT4X57/MM4kz7bK4VRcpKXjPAQhAYfujJXl9BzHC9F29bupr2l/waFm0DguRqVEvKTwnqmfNNfMH7JS3krp1kGn7jQuc9z1JlmTbjxHrXX0gSWbMZ1fHaqX1ggRND1eHRWi0cXdMAqaSFs31euclNb3ulxw2dab6C3rXMWqmk6wVVJd1ZSl5s2odMs/ko7s1bbEBQpxjt00sVMkNdxatn7FvzfsQZrTY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MUExeXk5QmVEUURDWkVXZVRBNU9VakZtaTVoVDNIancwZXpuUjYreXV1QzUx?=
 =?utf-8?B?WHdDbFhvZ2FxYUZKbWFuUkVmd3RQam9paURDNDRwUFEzWmhuVzFUTC9RNDBs?=
 =?utf-8?B?TjlvWEFUUHQwYVBVa3ZlK3NLZ20xdzBXN1U3Qy9md1hMQWk3T2dNZ3REV3BW?=
 =?utf-8?B?KzNrd0VpeEdhTllZRWtZbXZFcDllUWxvbE9JaytoTjdHMFhuM01HeFYrWnhw?=
 =?utf-8?B?NW03azA1V3F6dkpWOGgvZ2xMMnJUSUpDOFFRRVFybnlXVmZRbVpPdUtrZGhI?=
 =?utf-8?B?eW5tc1ErR0FjMHdHMVBTUFpXcDFKZWx0THhlZlJSSzg3RkVRQzZsU2lrMDgy?=
 =?utf-8?B?VUlWRFFmQndrNmJlTUJmUXJ6aG56blBQci9XTmdCM3hxZU5LTk9ENEVZMC92?=
 =?utf-8?B?anVTUDFydWliaURod2dDQ2thMzFOdlBHRWpDdFdWbDFUd2JBbkNmTkJaWGlr?=
 =?utf-8?B?M285RHUxd1ViUUwxZW9ETlAwcEFFN3h5WFFVOERWaEdqclNlRjVDM2V6WDdV?=
 =?utf-8?B?dEZ4bTFaeGE5cFdWL1VqWUhrNXRaQ0pXVE1vRGpXRklvRGZGWmUyay90ME1Q?=
 =?utf-8?B?Z3Y3Mm5rcktKSjhBT08xbkI3eHJiUHFBQnJmcDdPQ09vWXJ1alRUTmZOaDFB?=
 =?utf-8?B?M3BOQ1RCZjRwT2p1ZXg2SzU0WFNRMVdPdTBXa1F5OUlLd2dnZS9lV0ZtaGxQ?=
 =?utf-8?B?anpDQUJTOFVVS2dGc08wQVJxN3pzMUJJZ3NWQ1Y4aVJxY05Pb3RXWmZzMWpU?=
 =?utf-8?B?elVaY09rc2liZFdhYUFMSHVaMVlVQ3BVVWxKbzdDOVJJWXJ5ejJvSGJYcEQ2?=
 =?utf-8?B?Tm9mQ0dUM21TRERLckJvUUNmdjlTZkUvOGttb2kzK0VsQnhsODRuaGJkaERZ?=
 =?utf-8?B?WWZxVDlsU01BQ0dYWElHN0hDdnZuYm1oWTd6bW5OR0pFZjFDK3B2dS9XbE85?=
 =?utf-8?B?bEJ3dkl3dHlubndnWW9jZUg4ME9vUFJlTmxtVE01SnR2K2J6bHRoUDAyTERn?=
 =?utf-8?B?SmhXblB3L28wa29tcGxDa1VMbi9EanBNNGlUeFpRU00rZ2w4djFqUmhwWlNs?=
 =?utf-8?B?NHhHV2RZNy9zNzNhMVRBYXBqUkgyb2R4UC9VYWlaM1NpQi9MWVVVSjlabDFL?=
 =?utf-8?B?VFpocTNpUWhyR05QNEVWSjVJSTR5TlIzVEpPMGl2RWR4ckUyUDl2VXhqWmti?=
 =?utf-8?B?ZkN5ZWxtMGV6dDZQSUlxc0ZzSmpjaFdRNVdsWnFwd1JHRWNkTy9mYmRaUk9n?=
 =?utf-8?B?Vm45WC9DZTVDTEwyaXN3UnBWZ0dYOHQybDZBVDhzemwxOU1KeDdUa3VhakZ4?=
 =?utf-8?B?clc3VDc1c3l6K3QvcmtlY0doUnQ4eFBQamJXaWZ6NlJiaFFoa3FDclpRQXM4?=
 =?utf-8?B?K05sN2lLZkZsQXl1TmlaV1lUQi9CYVpkTi9ZcnFMM2ZrRVJ5V2Y3My9LZytJ?=
 =?utf-8?B?ZGlDb2lTaHk5QmxxcG1VZ1oyM253UzdYVHFSdWFWbHV5N2Z1TVErVEdvT01J?=
 =?utf-8?B?aEhLMG1rU29lKzM4b2FpaElvS0FDNFpjSG45d21KTkZNdVJDSHA2UVpYUDFo?=
 =?utf-8?B?QVhGOVU0RzFRNzZoY1JXUUV6N0d4Z2UxbkJmdHNnc1FNTEplUE8vZEtLcmlN?=
 =?utf-8?B?b2NVZnJlaG1wbTFUc0gvbVBxUmFsNmdXTjI0V0dZYWpOdk9RZk1TTmoySG5T?=
 =?utf-8?B?UWFmekdqK2pEOWFzVU5wSmVTdi9jSE02aWdyQmgwaEMwVFBLREVVSmhDM3kv?=
 =?utf-8?B?Z2xNdGVQRDkrMjlLeHNKeW5MRXYzV0lKcExqYnJnNDYwS21qOVBjWWdhUklq?=
 =?utf-8?B?NGtWU0ZVbDY0ZkdobkQ2WVJ6alhoY3ErWDZ0aTlKL0VZOHpmNkgxdk1KQTQ0?=
 =?utf-8?B?VXlVNDVrd0Nlb0FkMklIWHJpM1hrOThFSW9ZeTFDRjVoR3ptdnBoalVLUXZF?=
 =?utf-8?B?d3dZUEdqdjMzQUFpTDg4RFhaanBOR2FyYkZkaldNMkxRY3FTQnJ3RzlReDNV?=
 =?utf-8?B?eUZTdG40MnBQcG5VUUZGbjlIV0FrNXlOOU11OGEwQWF2a0pEVUpuN0VLQ2Zp?=
 =?utf-8?B?eHpCNExac0hCT1JDMklJT28xeVh5eVdOMWs2UDB3cll5aFlXMWNjTGNoVDBq?=
 =?utf-8?B?ck5UTXhjZ0NpVExnRkdhbWdLNERYUmU2bU9lTTlKWVBnVitZNTViUFAwTnc3?=
 =?utf-8?B?YlVDUmY2S1pFWDRMTHQwZEhwaW55QVZnaXl0WW5XQkVZWGFjSmFrL01RTjZY?=
 =?utf-8?B?aG8wdFpxcEtrU09Ic3JzeGdEWm96VWhDTTZYRnpRMWRPWE9ZSmsvTlJpaUd4?=
 =?utf-8?B?QlZqSGRWUy9SdExjM1haYndSRXZKYWs3NWduMHFoVDE1bDFZdUwrSFBldkZC?=
 =?utf-8?Q?GBOTj5Tu/zS2lmBE=3D?=
X-Exchange-RoutingPolicyChecked: Cr/MKrDNgxtceBBsLVlLEq9clMcqOJEiWB/PjOq1WzBqcOGF//V9g3xC0OTj93uoGhevT9QAcx70zfqYLHpbmNeOxNF4AKwzK7r8FGePFtlsqlIqhZCGo2As+Q3UrHMuZ3fN8Eik/ReZNghIQAELK+5aTlMLZ9OMe0ajpcY/1UBf6Ol9QjVMmxPyclD0LWYBv8lvLCPi+rUyqaa4gSnhYjH+5TtbG0jRD7fpXfFZxKil2dpOTAbGZhXMMalFN5nL7RYEvgD79dJ1tlvSjoeil3+M/69k76sbD5T574wCo5T3n0NR/nM5jQrnco98wEPOL4RDNeLj+ZPkpkCQeCZqmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 76339847-b98a-4a92-c7b4-08df5bbac932
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:23:10.9303 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GNXfl7Tm5wC4xSHGWvcMZ/8ExNuMtVbNTt/9Y81H1Pyp/0xCueR4n2JVU69r8P00GHQBYB4AjZw+paIEyeS7mgoiN9EUvtQrMjWTL/4HFL0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8183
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 6:00 AM, Vadim Fedorenko wrote:
> On 15/12/2026 21:38, Jacob Keller wrote:
>> On 12/14/2026 4:37 PM, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Medium] ice: ice_ptp_init() frees kworker before
>>>    ptp_clock_unregister()
>>> -- 
>>>
>>> commit 3165b2f94e31b43920f67f00beff739474edee0b
>>> Author: Jacob Keller <jacob.e.keller@intel.com>
>>>
>>> ice: add PF to PTP port list only after initializing
>>>
>>> This commit reorders ice_ptp_init() so that the PTP kworker and port
>>> timestamp tracker are initialized before ice_ptp_setup_pf() adds the PF
>>> to the shared PTP port list, and delays queuing the periodic work until
>>> the state is ICE_PTP_READY.
>>>
>>>> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/
>>>> ethernet/intel/ice/ice_ptp.c
>>>> index 4ac30bb92a075..58872e25c2340 100644
>>>> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
>>>> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
>>> [ ... ]
>>>> @@ -3551,16 +3556,19 @@ void ice_ptp_init(struct ice_pf *pf)
>>>>         ptp->state = ICE_PTP_READY;
>>>>   -    err = ice_ptp_init_work(pf, ptp);
>>>> -    if (err)
>>>> -        goto err_exit;
>>>> +    /* Start periodic work now that the state is READY */
>>>> +    kthread_queue_delayed_work(ptp->kworker, &ptp->work, 0);
>>>>         dev_info(ice_pf_to_dev(pf), "PTP init successful\n");
>>>>       return;
>>>>   -err_clean_pf:
>>>> +err_release_tx_tracker:
>>>> +    ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
>>>> +err_release_kworker:
>>>> +    kthread_cancel_delayed_work_sync(&ptp->work);
>>>> +    kthread_destroy_worker(ptp->kworker);
>>>> +    ptp->kworker = NULL;
>>>>       mutex_destroy(&ptp->port.ps_lock);
>>>> -    ice_ptp_cleanup_pf(pf);
>>>>   err_exit:
>>>>       /* If we registered a PTP clock, release it */
>>>>       if (pf->ptp.clock) {
>>>
>>> [Severity: Medium]
>>> Can err_release_kworker destroy ptp->kworker while a concurrent /dev/
>>> ptpN
>>> callback is still using it?
>>>
>>> On the clock-owner PF, ice_ptp_init_owner() publishes /dev/ptpN before
>>> ice_ptp_init_work() and ice_ptp_init_port() run.  If ice_ptp_init_port()
>>> fails, err_release_kworker cancels ptp->work, destroys ptp->kworker, and
>>> clears it to NULL before err_exit calls ptp_clock_unregister() to drain
>>> active callbacks:
>>>
>>
>> We really should delay ptp_clock_register until everything is
>> initialized. I'll see how hard that is to fixup.
> 
> Ok, as you are already thinking of how to rewrite this part, could you
> please move periodic work into ptp_clock_info->do_aux_work. That should
> simplify worker management and make infrastructure work easier as there
> will be common name for the ptp worker process

The reason periodic work today isn't part of PTP is because the work
task was previously required to execute on each PF, since each PF needed
a cached copy. After patch 4 of this series, thats no longer true.

I was hoping to get a chance to send some of this series (well, a
version of this patch and the semaphore lock change) in this window
assuming Tony gets some space before things close. At this rate it looks
like timecounter as a whole must be delayed.

I can include a change to switch to the auxiliary work thread after the
timecounter changeover, would that be acceptable?

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC41606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=EsVRupIW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hUxHBuUE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C39C240CB3;
	Tue, 15 Dec 2026 15:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EAKjJ1BO-m98; Tue, 15 Dec 2026 15:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B15DE40C64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797348363;
	b=Mi5xgWI7XDpKd+PZhLDxYoil03jnjl9y4Yh/kiIfWPPGABfCcN6GTLrBf8xbZzlj7C/1
	 7k65qRGBO/w2GvgpailYJV3bXz8jLXsb1T6mnyEeE1iaRkk/MCcF/2VNwypNdQaJwFAjQ
	 VSN7+kCRMeABmV+BRjdcSTj76fJI9o6Sabl38asrd8a84uRwM4Y0rW4Qr7haWYd7dwesy
	 E7e+8GqDuHi23pJtJyuuqALNdGM5QyZ0zG2oqAWmGYVQEUoaXJxkZb4BxdFzVtdRg1IVY
	 cwcux2JPEPiaA+YnHXxumFAAz7ZDo1F13OmLbD32Ek+bfmXDzIFug5uhL+ZYw7EG41A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348363;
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
	bh=Zv/34rrUESVYS4qYJTJRE/Cb2PcYSXae8HSGRzCNjPc=;
	b=Lq/4gPKvcjtgMdh+yh38beVLZ2KMXlvcY7HuFL0VtmSrGzgCGCqh6EVWsVH7XFNASGB/
	 34uODj9MT/iDVQ4XLRdgijvM7tF3FCEenC3VVi0wqJhbpDzC5a3YpJyIZXt+OpBOwpjy3
	 JEZglEj1dBqYEf9irAe5p2weApqH+GhddW6o5oAnVKj6mD7VGOyhIKzJTB6Jezf0rIL6R
	 VBz4BSDhrcld9nG94mWkAkP9ldNaMTiYer+//iG3h+kl5/PW8i5OwfJ150Bn9Wob6VKHi
	 YfVL5s883h6TUJ5ik7C9rDCNqmj9UE1N6pSmoIteHUfjo6C8wxJc2RKwiGi+wvN/YZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797348363;
	bh=Zv/34rrUESVYS4qYJTJRE/Cb2PcYSXae8HSGRzCNjPc=;
	h=Date:Subject:To:References:From:CC:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EsVRupIW9yxzBxEJnHtdRktd/OSbEpVYT+vEdNvdBnx5ElvwZRGFp4InZ8zn+8eiX
	 4ULRu2Izk9f1zYPv5H9OJQRIoP9NuK5bcB+sLVJS0z7L906W70KQwn5GVl3/91u1nl
	 to1/IDvEvLtPKVH7N++eF3sGe+DvnG4pLA3UIvlan5CJEmpGOMEKOW1kWhia/IDvxo
	 AdNVin6xeyBn7qFsrEEa2kEVeDP66mNSbnlgbCUgG9qQfI6dGbxPKKVNaNXGXFJMeX
	 KL2D4uo/1qQ+lZDLTyGBLWGLLFedNLGXyvsdmlE4A/dYIr7gYwLHxI3fNoLfOCoRzt
	 dPRsIcHdhdJsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B15DE40C64;
	Tue, 15 Dec 2026 15:26:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DA77F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:26:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7ED0C810D5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:26:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NVXYGp3SmuCI for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:26:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D879810D4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.9;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=hUxHBuUE
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9D879810D4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797348361; x=1828884361;
 h=message-id:date:subject:to:references:from:cc:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Zv/34rrUESVYS4qYJTJRE/Cb2PcYSXae8HSGRzCNjPc=;
 b=hUxHBuUEYeK9cGF8BraH9IoMfghGFrWtaxQP0v09tzS3CapwAghZcfeB
 ERtddv3KUFvgsmbLhIZ53SJqfUIy8RaDQKXLykyhahyVr4nc+xWqu0CbY
 Jbe+hUdv9NVnT5lIVoQqDFeRN4U94fIF24hl4Tiu+jTMTFS7rfF0QEE3Q
 +8fZ85NvRgo4mv+K2kbeT7+GbbzVcMkfY0Lz/bltpY7Bsf9Wbb64V7ONj
 jJRNgNzku05Hr+fbJ828nP7ZjTmsh+GXvqZhrzP+gIXmh1soAavb4MUjU
 XWRYrH1noiS6rqntjGTijxwAH8eNBEp1cOmd/6S8VXCt8yTLR0Jv/W4zl w==;
X-CSE-ConnectionGUID: c5nyPhVnQJ6NMdfT7GozBw==
X-CSE-MsgGUID: RrhaHwphTKi2+s6R18uQAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351201"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6351201"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:25:44 -0800
X-CSE-ConnectionGUID: NprAEK4XSwmh7GeCbsfb7g==
X-CSE-MsgGUID: SrX+IBkHScG4PgIUSDl09A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16811326"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:25:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 07:25:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 07:25:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 07:25:43 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by EAYPR11MB461652.namprd11.prod.outlook.com (2603:10b6:303:2fe::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 15:25:41 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:25:41 +0000
Message-ID: <80e524f3-eab3-477f-821f-c0578b2aab62@intel.com>
Date: Tue, 15 Dec 2026 16:24:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5 2/4] idpf: enforce strict ordering on BE when
 reading XDPCQEs
To: <sashiko-reviews@lists.linux.dev>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
 <20261215150523.1754126-3-aleksander.lobakin@intel.com>
 <sashiko-outbox-270933@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
CC: <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <sashiko-outbox-270933@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB9PR01CA0010.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::15) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|EAYPR11MB461652:EE_
X-MS-Office365-Filtering-Correlation-Id: dada2188-4d07-48c0-5bcc-08df5abfad9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: j7GsMxgYXuqIBWmLCPKUiSG+jxKZPQRb8DlYFyYDOJ4a2XnCgPlTfbz4BbSZCAXarMNzo41zNLTR70ZKvxMz4B3UZy1Ai/bBTeD+tPPMzeJP/cDW/tLMDWpchI5TravUVMG4BFPkpU2B0uFGF4mtIMS5AhxaoFnzGqgMqmyH5ttKyCnlZP8Ve5CNvCLwuJ9+SefZVa6F4tW6b0d+m6mm2dAiGv8qLKjwXSayFw2OJwGXkaeuJ469IUxPelFC67pxB5kVNWql73zpltUF2Rv6XNNVFpNhn3F4vJ0lRV4PUfDKoT3kchmPu7CsgBIGrfbfIxNdK5UYgPi+m/cwhkSsABuAYrlthLFSkSwhQSQszYCvbEUuGvEW8MuAwdwTpWSweNGqKzf44GrECrkkNFahvU4ErRv1iVAQXjT2qya4Z3VaDJZdoZss8yIbC014tFEuxpgM9Zoc20/03C3sT1EdiMdiJFyKkigJkmptATQKsJuXRH7MMhU8eLldZ6wyeLmnqWqLAvndWSYN9oXsOKmQwgPj2ZLWg8n5I1o4M1eo1TG8ayDP66DmmI6MC5S9mxxnsnC4Bc/aDaXkRW31BJOY4nRzMEURExmx319Ws/FrpEUtNi1QP3QHSouHiWvKM4O4XZblOu+bQ/qi58/bfNK7YCuVvqyjMDjpr7RO79GF+BA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YUh5S2ZlSUZLVi9vNjRlc0JkbmtBTFJmUzBYMmxMWk9nekxkTDRGZ2o1d080?=
 =?utf-8?B?ZkF4Lyt6cVZvZFJmNVRtWXFGaTBlWmRIRjJBdmdPaFE5MFk2MEtLYUhjNDZF?=
 =?utf-8?B?V2xyZnRPSXRKcWowbEFoSVM3RVl6SXhQNFZyd1B0MDQ5V255MzNnZ1Q0NnVv?=
 =?utf-8?B?ZElLUmZwd2phQnZpK1NFOG92aldGRDNWUkYrQzZWYm1RcHo2dHFqYWJNNzE5?=
 =?utf-8?B?QnpyZ0dnNzR1NXpnMlpBb1VJc3lhNy8yVXcvdGlaQjFlNG05L0UydUlSWVZj?=
 =?utf-8?B?VGtDeThrK1FnbDhBR2l4NEJZeHlDU1BLMnRGZnhpQ1VjaFoyejhCL2xzMVRV?=
 =?utf-8?B?TzByOXNIMXUzY1NlVWd0YnZXZ0MvWlRIamI0MWk1WFdIMjl5Qm5HTVFvM0RZ?=
 =?utf-8?B?TktEOXVDVnhaZko1VFN6R0RBcHFlcVpQQThrc1J5UkVYaHlzZnpjanNCS2VH?=
 =?utf-8?B?UjhpMmVRVElrRTI3bHRaTTIvdG5IMTN4YW5oY0s1dTFURVljWDlCbDYyb0ZP?=
 =?utf-8?B?UC9ITDBUZ1JPSldEc05RaEExTjB0NjRVSTlyTE5lRkZOeWhrUjlwZzNMaG5U?=
 =?utf-8?B?eTd0TlltNjAyUEhwYjBJQnJmL2dkWHNDYmdhQTNta3BHTmRUd25GTGdRSEkr?=
 =?utf-8?B?elNJa1VjdGo1anJ5cXp4NWcwQ1A4MGhiNmF5SE5VbzlRaDdlKzd2VDFuNXNt?=
 =?utf-8?B?RjB2RkJuWndIbTh5OURiTThJQXhTWTk2QU5tSk5DdzJ6L296QmdDbUFBS0pE?=
 =?utf-8?B?NUwvM2Izd2ZnVERJU1hoaFcra3FDRUdWRENWYzUySnBCRkkvU2p5bHRCWmRs?=
 =?utf-8?B?VTNzVnNUSHlmU3ZMYjh0Y1VxZEt6dXIvTTV0OGhBaXpWM0RnWWdrWjR4dGVV?=
 =?utf-8?B?cnVkbVh1ZGdVY3VlRTJYL2VQcFptZ0NEdUxlbnFqWnJmUG80RUZKZWR0ZER5?=
 =?utf-8?B?N2ZlWk5uTk9TWCtCVDVLWUNKQWU4ZnV3WlpwNVNiUVdMaWV1VjNRM1lxK09v?=
 =?utf-8?B?QnpKYzVVSlpTallaQUk3SE5lTGpIa085ZnRESHRraUhKSVB5NnplTzk0ZFp6?=
 =?utf-8?B?VEtDdG1LMmFQR0ZFUmRaQzJBem9XT1BoQlluSXMzSXlBMGozbE5JOWxFM3k2?=
 =?utf-8?B?Q3FvYmxvQmdpV3dQekJkNkQ2NkNqS3BaVjNkQkp6TzZRbDFzUGhVeG83RVFu?=
 =?utf-8?B?WnZRSi9pR0w4cnptUkI3dmNodzN2ZGxNTXMvWVRoL3I5RFVXVytQKzZ1Snlv?=
 =?utf-8?B?Z0dTczIyYTd6UG1NbmxHRkswaUsvZ3dFM0lUOEl5R1hwb05mRTZPRGc4VVIv?=
 =?utf-8?B?V2VTTGZnMy8zVFRKRkNPNmpPSzFMMklwZXpGdzAyVkJtSDhlRGQwSWltdTIy?=
 =?utf-8?B?cExUUXBzYWxYdktOWithK0hFTDl5bXJ1M3hTMTRhVElrQ0dJWHlLekFIKytv?=
 =?utf-8?B?eERHVkNiV2ZURGlDZ2hYaWE3QmFGdHZVRjJxOWpyUmJFNkhnQ3V4Rlhid0Zk?=
 =?utf-8?B?cjNNS1FNK0lyOG9qOWVJVTl1RkNycFJhT0g5UmtkdnQ0Y2RjSWNlS0hpY0Q3?=
 =?utf-8?B?MHlUdGhDVE1RVkVtakdSd1Z6emxBZ3c5Mmh1cktUYUJIT3A3bVRDQjJQUFhE?=
 =?utf-8?B?ZGxUS3RXa2NJcWM5bnNMOEtwZjRjVE14K0xSSWc2NjNpeHAxcmRnV211Vmcv?=
 =?utf-8?B?N3puQXlZV3kwaE1saXpjRGpYR0xZaS9UMmtiZGxoTDA3RUZnTUFINmRGRTZw?=
 =?utf-8?B?eHlqK2RYWW4rNHRncGdpYk84OVhCUWhzOVNxcEJRQlBWQ29ERVduN1B1elpj?=
 =?utf-8?B?MVFDeHB5VzF4NFI2bUtzTjFXSlpnb3dMRmVBa1RRMWIyeHpKSEVTS0UvSUtY?=
 =?utf-8?B?SlR5enNLUFMvMklqZ3ZKRnpQVFN0eTFzVzU2cndsUGdGSEhIUjVxL3d0WUVh?=
 =?utf-8?B?NmhLZ2lSaVUxTnhJV3NRdFBub001a3ovRkNiU3FCc3J2WXVvTTRDUWJNZlJo?=
 =?utf-8?B?S2dKc29zbVVUODRoOVBpYi9XdWhua3gra2c0SFVkUkVHK01wdmk0QVAyQVZ2?=
 =?utf-8?B?cFpUNVJZT2pEUnRNaElaWmJOZnUyTFUrc2tZNEZPL3JBV0V5ZmRmUW1MU2F5?=
 =?utf-8?B?b2JPMWZ1UkFubERhOVVPQ1RIUmYrTWpFYTROQ0tFTEpJSlNSUXhRZ1hlR2tV?=
 =?utf-8?B?NjRMQmJBZHBmbXdTd29SbElMbmxzUW8xOGZUMXNJT0hHc0ZJVXpVRFRMVWFs?=
 =?utf-8?B?L0puc2FmdU14WnRTUWh5Y2Znb2VQQWhZRU9XckpvWTFuZXZyYVBwNFg4UWMz?=
 =?utf-8?B?ZXJEcXc2NEgwWWNVQkVjbWNDb211WCs1R2JRdjhKZ3lOdGdGYVRvcDVxZWRl?=
 =?utf-8?Q?g466G/Em2NQUcbXE=3D?=
X-Exchange-RoutingPolicyChecked: eYYIvVA7qvdO7LGz31UM5+qDppfGJX1QLSW5ibh32QNzpCbxdXoiMmjLBaGZcw0SVZG0/r6123/oUDA9UywZ6VjSV0D1jIqb6PnrB11wbGDPAWziB+3GpjC6kWnKGey8SFMxuCH3hSJnxkgEYHGP9dQKifMrCXa6lZtqaH/NH4rui+OQoO7S/eEJRJ59ME7toJSffpkZOwD8rh8hAOvJRUfkZnN+w8/bbi/r1k8rPycjUFAwl9aZ15dGvlbdDC9swS9EWmUy0xrGpEEszpNiCesDXvnYSHXV/RBZ0h91GVQwMjVKP97mA9IchVT5mHqgk2GzuhFQJY3Td/eB9N0nwg==
X-MS-Exchange-CrossTenant-Network-Message-Id: dada2188-4d07-48c0-5bcc-08df5abfad9f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:25:41.2973 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9bsXEeKx8lqSAYKSC3/AbV1iROMVG70bizRfgBz/0Z0lNqmCUfyatGCTiJ8ZbF75Stk1ppkKSMKRokUbKtugjFexPWi9wagfrs+/g9/bJ/4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB461652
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sashiko-Bot <sashiko-bot@kernel.org>
Date: Tue, 15 Dec 2026 15:18:45 +0000

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] idpf: missing READ_ONCE() on DMA loads in
>   idpf_xdp_parse_cqe()
> --
> 
> commit ffbadf67d15e5a9c30f4c9ab6c5f7e9765bf6dc4
> Author: Alexander Lobakin <aleksander.lobakin@intel.com>
> 
> idpf: enforce strict ordering on BE when reading XDPCQEs
> 
> This commit changes idpf_xdp_parse_cqe() on Big Endian builds to read
> qid_comptype_gen first, validate the generation and completion type, and
> issue dma_rmb() before reading q_head.
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
>> index 1d8ed7ac3e178..48320ea004dfb 100644
>> --- a/drivers/net/ethernet/intel/idpf/xdp.c
>> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
>> @@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
>>  #ifdef __LIBETH_WORD_ACCESS
>>  	val = *(const u32 *)desc;
>>  #else
>> -	val = ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
>> -	      le16_to_cpu(desc->qid_comptype_gen);
>> +	val = le16_to_cpu(desc->qid_comptype_gen);
>>  #endif
>>  	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) != gen)
>>  		return -ENODATA;
>> @@ -247,7 +246,13 @@ static int idpf_xdp_parse_cqe(const struct idpf_splitq_4b_tx_compl_desc *desc,
>>  				IDPF_TXD_COMPLT_RS)))
>>  		return -EINVAL;
>>  
>> +#ifdef __LIBETH_WORD_ACCESS
>>  	return upper_16_bits(val);
>> +#else
>> +	dma_rmb();
>> +
>> +	return le16_to_cpu(desc->q_head_compl_tag.q_head);
>> +#endif
>>  }
> 
> [Severity: Medium]
> Can the compiler still split or reorder these descriptor loads without
> READ_ONCE()?
> 
> On the __LIBETH_WORD_ACCESS path (enabled on weakly-ordered little-endian
> targets such as arm64 and riscv), *(const u32 *)desc is a plain load.
> Because upper_16_bits(val) is only read after the early returns, the compiler
> can split or sink the upper 16-bit load with no dma_rmb().
> 
> On the Big Endian branch, desc->qid_comptype_gen and
> desc->q_head_compl_tag.q_head also omit READ_ONCE(), allowing the compiler
> to tear or reload qid_comptype_gen between the generation and
> completion-type checks.
> 
> A stale q_head causes idpf_xdpsq_poll() to miscompute done_frames, making
> idpf_xdpsq_complete() prematurely unmap and free in-flight DMA buffers and
> underflow xdpsq->pending.
> 
> If 32-bit descriptor writeback is atomic as assumed for little-endian,
> le32_to_cpu(READ_ONCE(*(const __le32 *)desc)) avoids both the #ifdef split
> and load tearing; otherwise READ_ONCE() is needed on all descriptor loads.

The writeback is atomic, I'm wondering: since when do we need
READ_ONCE() for descriptors? It's been 11 years since I'm in networking
and I can't recall a single driver, it's coherent DMA after all.

Thanks,
Olek

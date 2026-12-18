Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAB6606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 21:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=O0V2yAdA;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oJhlYBZ3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25D266100F;
	Fri, 18 Dec 2026 21:09:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypBcxN_CdABs; Fri, 18 Dec 2026 21:09:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 324DF61003
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628155;
	b=LC9jJVcHeX4BQ+ItXV/6Hx7WexjQJhn/koDbTaxsDoShQSbEqQKqs1ftD4vh1/jt4+T/
	 0GBsRHxnCE9zg4sjjfIlgMITuZQP+RZaMn4THupQantmU3aP++b5x1qU4QfLFV7l03r3m
	 fr+xaTnRhCKTDhqdd8qBijrwn3wT/b0RbWdr5GfCjUDhEKQ7YSTWs7y6E77o4N5LPbq6j
	 cWAsLl7NWCYVNfLKc4Igavu4Or2PhJWEXWZBe/3FULXdjD62kQlQvTiqV5P/VjRxkJr53
	 INkq5KTpAkzRNxqdaobpgOmFdUeQRV1k3415VRaRj2BqrV5s9vqb3rWzCq+d3eRy2hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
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
	bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
	b=WYIW2MjolPkEdGKUrBF2BHJDRRz38a3SVcsQizlBYz4+gUQdK82LDVrO+oscYvjrAbRM
	 WlC6QUkOQ5YOZSYFwaxnqN1O/dTfhCJqtHQS48TqHT56hR75zVabzMP6maDHjqpohKfZl
	 qLr/mdgGu8GfLtZQS8utPlkr/ErnDoSSNcXEiZ57MnXiS9AjvkKSZZbHIqc5Vi8i3Wopk
	 YFKyNCyoycy5OglwS5N1VAPpoiiBmODtKwco58n1WcBl9aU2+fHfep7jocYiXI0ERaz9C
	 2ohpBF6cieSTx/lf8uGiBGq4prwN0cEMV/j0AQ3ImWTUzxnvrtwr/uKtRJrPuqkakxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797628155;
	bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O0V2yAdA9IhDTKCkQuCXOGawNYRNaPtnKbALkDAlEW5qOZpgVZn3+yRaGEURiyrFs
	 Mc5oDa5IDy5w3LOT923o/hxpbShnpjqXEElNg7MJQrcICEixs4TEggBu/4ghMSeC+b
	 SRjc/ZpIqWNnW4S66i5dKbwwM/3IPiIbExY/tAG49OlrsFzGD6PWcEAophmGFepZrG
	 7s0dH+GvrQ+uwKgwsh2fuzlT3qH8omJpdCW4ZG0eqBqdvlWAoYMq5lgowNhlmWwiik
	 nlLERxY8DX33IuUbUsyjsihZDljFMIREDYcwjIB3HuAse2DeqxzdbtJ6Yl0C3u0zxx
	 +nXlazu7dw46Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 324DF61003;
	Fri, 18 Dec 2026 21:09:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D5B030A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:09:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 13A3182148
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:09:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 46vmxUUHBEoB for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 21:09:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07A3182373
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=oJhlYBZ3
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 07A3182373
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797628153; x=1829164153;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xN5SGQ1UcbET/+urORuk35dw5YXUYTNCzwFBHIyp1Ow=;
 b=oJhlYBZ3Y6w0/DT6wjGUvk0cc51M74lwkqQPiQuMecAmuDTsW+JqtQpB
 RuCAYzApaqQlJGVG18BivIUw7tvGLz+RQ7+kBKF/tHvu0W7sUSkrZcC+9
 OOjj22kR0h4+T0wu5meXXbnjkGcjcWbqSjwN7Zu0ik8j123rRm4rtgbsJ
 Up+8+3pa31l22CB188eGlFbp+IoHqXZB+tdxODUF9DMMBQpL1ApUohNji
 0KE55G0qt22usHoS/XJMOyNqL+g2cKEZP/ZqLEIWSVfp1JysUmLU7lIg5
 Z/uiUrAQ2Ue2LBUySr73bYWmNcjw77zPPyT+Hk2w5Lo4QKgPAuTQY+Wc7 Q==;
X-CSE-ConnectionGUID: 7rs2bSChTpyZc+Pg0I1UqQ==
X-CSE-MsgGUID: cD/zmOc8SweMo0GINdwpPw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807438"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807438"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:09:10 -0800
X-CSE-ConnectionGUID: 8T0AirZdSdOtvpH6ZHJr7A==
X-CSE-MsgGUID: 1gkImAh3So2INzn0yL7wKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="20087515"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:09:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:09:09 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.2) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:08 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by LV8PR11MB8536.namprd11.prod.outlook.com (2603:10b6:408:1ec::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 21:08:59 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:08:59 +0000
Message-ID: <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
Date: Fri, 18 Dec 2026 13:08:55 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Jakub Kicinski <kuba@kernel.org>
CC: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
 <20261218114849.7e7887f8@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261218114849.7e7887f8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0367.namprd04.prod.outlook.com
 (2603:10b6:303:81::12) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|LV8PR11MB8536:EE_
X-MS-Office365-Filtering-Correlation-Id: 652667a3-37bf-4a2a-26ca-08df5d4b217f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Y9tQpsel0wyIMeKDHdec9IVwJjhNeW+mVYxlLkcZNZvqnDb2GvH+ckBcuuQ2rTDgS5Tm5Xuiz3aMI6JtfMHw5M2Bfu3yfLO4Y42duA2Zmpl2vcIqL5nsoJm8NhsTUmNJdvrAabU9b3SGdbQoGJ0EtrQCG+WJuBX4xBdjIBzY8aAiwFzYOJ/MymOuyc0jJkjv9RGxThHep7WPvdpn6vtOSziaOnVjjCKeWVk6do0LTRqvaxCoX7qn9gCtnywAzNaFSPuq/Xp8BXWjQeO/Tn1QEe/h5/kVUab9YErAJVqshIbjimv6K9RyhVxsfI5l6Hecml26jpArnEX5MvA1w6EDJtpiLyEUi3GX4+a6CL4k0fmtIhvx5OTZ+bDP7I2Iq5WlJ/wQ1a55iaHzsll08LV0cHa1rJCBwTUpEuT9GCyDE2BKDdBdE7PGKYw93olLVZ7o9otmQxxp7hpsDMd3qxuLWXreiRy+iPURmHVWz+iaMqFuHS29Clie5Tk9+vVbjJU9k2xpyS1OMgFB9SDUZOqBtqF0aDt+Czk3e05GQqryrqiBgMHngX889RhF3EmfxsEer2N7mY8EVDUh/cphKU80DgXzuUy6PWsvC8FGTLcDLEkc1RsuUgqcmF3RF5ZnXZcO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0VoSFMxcVdJVmlpejFiUUdWTkpQQSt1OHFjaHFuOWpxTitFWFlDc0dUUzdw?=
 =?utf-8?B?VGk0dHBBODFmbi9Wd1FRSGRSZUhFR3k3RndtRFpxYjIrU0hRaFNJVk1HdnJL?=
 =?utf-8?B?OGtXbG1UUy91bDJwaWs2M0R4bEQrREU1ZjF5VU95UytobFoxMzlOL28yQkNu?=
 =?utf-8?B?RzBrSWtTbUlpcG9sL2M4elAzZ1ZoSktWcUI0QTBEb2FaWiszbklmenp6bVVN?=
 =?utf-8?B?NDVRK1F2RjlhMDVhVDBKV1pHOTlMS3RxUHdpcTNwNFQ3dWFBbGJGTmJiKzVh?=
 =?utf-8?B?SkJaS0RKbnUzeXI5OG5obHd3R05mMW5oZjEraEVBYkNaaVBXRitpRStpMy9z?=
 =?utf-8?B?RVAwTHkrTkZ2Wmhvd0FNa3dwNU8rVXJMMWd1cDJrYlUxVEJyQk16U3puUU15?=
 =?utf-8?B?Y0Q1bVc5b0NyNC84b0IyUXdhMGI3TTZNTWNuZUd3am5hZmRhTzROTjNQdGtT?=
 =?utf-8?B?dGVJT3puR1FBT3hRR0dBZk0rUE9QZUhjK0ZDWUs3ZjZHcXVBR0l3V3dySkZU?=
 =?utf-8?B?VGNpR0wzQUNzbExuMjNUbktIdmFuYUpBb0dpY3YxbGlDZk91UVNDMU1IazAw?=
 =?utf-8?B?L21hZmFCMmQvYzVpWHJyZnUyNmszVzFGTDU1TmJ6bEIvRlowd1R3Y3lURzlE?=
 =?utf-8?B?OENxUE9iSXp0SWI1cUl1eHQ3WU9JRDdrTVhqelIyVUpzQkZpMUJmL2taT0Jx?=
 =?utf-8?B?bTdENGsxUXB5SVVqekx6bUxqOCtkK1hSVTZZSzJvWVNsdHIxTW1lcnhmOGhS?=
 =?utf-8?B?Y3RwTnFlV29yUEtOVUxybG43NUlTbzA5Q1dEQ0RHZ3FPbXhoZ2o4SHBvVDhQ?=
 =?utf-8?B?TmFrRlE0ait6N2RXdWdERk12bE9XNm4vSWtlQXZEcGh4QUhaV1QvWUI0QUZY?=
 =?utf-8?B?YXpNa29ySWg1QTRGZnFZYjhlTDB6dE9SdStQaGlpMS9ybjBFQnNGT1RHSmpk?=
 =?utf-8?B?ZkdIR3ovdUxNczNzUzVaUkJSY3RRR0l4SDdxMm41d21zR2w4amNWdzRqR1kx?=
 =?utf-8?B?VmNZNk1EMmcxOXdvcE9JbldwUFEralk3WXdmYUJjR21CSXdLMkxOdkZNM0Qw?=
 =?utf-8?B?MzBrWHoyUzVPSThXd2szSG1CZ3hOdHRWODVMREJ4OWl2TnlZbytFcGIvemtH?=
 =?utf-8?B?M0tOWnkxa21mZGRxZk9iWkw1S0NMU2hCTEhpRStDZzZRSmF4TEJzY0k2NjdV?=
 =?utf-8?B?bjV2TzRoajFVc0sreXd5Y0RKZ0RQcmtnZDVBbE16cUtFTmRsS3prZ3drYWJa?=
 =?utf-8?B?WkpmM2JGSVU0YW9teXpkcXMwS1lKekdIUmNmL1haK0oxNmtLU3I0Z3phTVBP?=
 =?utf-8?B?Vk0wRWRtVVBSeSswR0hXUjh2aWVpU1M5Qk1ETkZTN1l5SWFKQkliRVhQU2Fs?=
 =?utf-8?B?VXJiK2lhNU45R205REFmamkwMGl0NnlFRmluZFNrcjErdjZlSnJ4ZVo1NGg3?=
 =?utf-8?B?VFVpM2hkNUVYMFM5eWZ2UThIdUVYL2JQcU8yRmJmSFVPbFgvSUkvajhSU1RC?=
 =?utf-8?B?eEdOK0dmN1lmdkxNd0FjemJMZ0c2bkNjdUxWdWs3Y25LTFJrTFVxWVdwQnJy?=
 =?utf-8?B?bTBGM2JsU0lUeWdMTHh1K3hnSElOYXhqNVFoT0kvTndjRlVUV29uTW85OWE0?=
 =?utf-8?B?N0didEptZ3E3WXJGSzRaVDNtYld5QVFVNHdSajhvTkdyK25qNGJPUW5qRUZT?=
 =?utf-8?B?REgwUkp6VFVIdlNQNkh4MDVFWHA0NUUvYlFKLzRqemUwTmhNVTRPVWIySFFT?=
 =?utf-8?B?N3MyRndWZE50K1FyVkExbXpTd2EwVU0yS0lvaTJ6Wk41aEc1OFMrNnFDV0Jv?=
 =?utf-8?B?Z0pUSTl5NlZydi9lQi9XM2pDak9HSExtRUFUK1BuVThWOEtISzlCT1dnUHkr?=
 =?utf-8?B?ZHdYa081TFhscUJoNHVoRE4xMEx0T3dFd0RIQll6aDNLd01DNllibmt4R2h0?=
 =?utf-8?B?ekFnS2tmWGJiMjY5UGlwMUR1RHRLYlQ4QVJqVTcrTUhUeWtSelVwTUhORUg3?=
 =?utf-8?B?M2loMXVqZ1FKQ1pYYkVaWlE1Ry9CeG9JNWRhOCtWNjN1NjRPaTVseERDbjY3?=
 =?utf-8?B?YTdwUzJzdGsxdjlacFFSdmF1emp0TzIvajlUQ0hzMTZzTm5aY3BNTnI4UlFs?=
 =?utf-8?B?TlJoZXVYRGh3MjdJcEZIVk1KRFduOXB2TGcyazRNLzNQK3RPZGU4SnR3TUtO?=
 =?utf-8?B?U2pXQ0N6Qit1YTd2Z1NLTm1SdWZZa1JjVmJYdWlKZVA4MTdlcXpaeS80TzVB?=
 =?utf-8?B?WDZpSWVWRTNQaVNobmpMMEJPWG5XUkZEbVp5Y3g0MFRiblZZeE9kSVJDemxv?=
 =?utf-8?B?U041UUFtcjRGZFVXbjBBRVo5RDRzY3VhTGRoUmpmU2taU3pIck5mQWlZRHp4?=
 =?utf-8?Q?in4Ge9YV69GvMzHM=3D?=
X-Exchange-RoutingPolicyChecked: H5jfo0YN4KRzTi9irFCyXjlNylGCV2Eg5By3jVQfslKjBLJOdkSXIuSVkR4F4uJSNKJm+IHrfwihLYm3rjTFioplE3oh7Tz4fkDE8LN4vH6kHGIB74V8HJ2UgyJnWgZFHDTLozJk6XqpVJrGIDOlyp6GM+12+ZqtOmQxvdH6Y6r5OJ+DGGHM5+JxOMFdNkKvcrzi9GHS3LoYKW+JAzDRwVyVcF4crcDgibr/Xt3yoFJmjgqqeQBdhBrowC5UO+XmJclV4xrxvnhEFaGqStwa9EKFHc1goA+75WypFQH0cgxMdyFkLLICq7lv4DZkd9v/zBslUNplhJ62CMjLWS0lLg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 652667a3-37bf-4a2a-26ca-08df5d4b217f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:08:58.1938 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uflvJToEZRSlGFDmpiATPepWKdWtV+WLJQROjfsw1DZz2lsIBvAEPb7AHrlbOTip/wxZB7WH82R69ZiE9UWt+Gt73+L6MROpxUtcwyvtbZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8536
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 11:48 AM, Jakub Kicinski wrote:
> On Tue, 8 Dec 2026 11:04:36 -0800 Tony Nguyen wrote:
>>>       Changes in v2:
>>>       - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
>>>       - Drop Alice Michael from Cc; the address bounces.
>>>       - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com
>>
>> Thanks for the changes.
>>
>> Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> 
> To be clear - I don't think we will directly take patches tagged
> with iwl-* Please take this one to your queue

Would you be okay with us asking the submitters to resend acked patches 
targeting net?

Thanks,
Tony

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6FB606A323
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 19:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8Z7wu/LI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YacjQTa3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FDF840AEE;
	Wed,  9 Dec 2026 19:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQz5uS8zYTh3; Wed,  9 Dec 2026 19:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BFEB840B92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796844925;
	b=UxtE+8e3sWX3I6cH3AjHRrThYYnmhB1R/oXCpGv6sjfNIkGiw42hn0hl58vvHSc3R8Bb
	 6qlQ6LXfUseh4HqHLPEhJrOQyD/fspQ7C7VGPXnGBsCSAcLBDLw28gJ4u2GcXZgkgSBw3
	 2bIii13Yf7clr1vOe871d8sm229mjz6xZVu/GSCsVU2RDX0eIRM/RL3fX5HlR8z1yMCEY
	 Hdsq+lJ/hLZLquL1tsYWM431sGUxYnxZakmlYXkSjutgbEsFSPUZkwHs01aFzBFS06zoS
	 SNZI10Ijw9T+PRzNVIdYSTWQk3WR955O0WguBcrAglAV+Xx7ruR5qwGbIX0IyMEfKMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796844925;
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
	bh=NgQ0sN3pn51biWYCEfUAr5mYZPhj6UroJxLDawsnyls=;
	b=GBoIf9ipWbkkgZbWhN/v/N+Yv8NyeRa/IrxRL8ihM2y5ZTkABDNlvJzKWLKJctOydvcL
	 zzeWbe1uK86No5ii4oVBt41HhbTcKlxyrnsx1OTapLfIYY4oadrz8k8EC9QytW/snz5UM
	 ZM4DlRJsMTTtMKo1y9E/IKaK5+YrP0x9TlgdxsPf3V7/KiNw1pAsD0HLL48/vUah1LdVg
	 P2pwjFwdGhDgFDHD+AP+HbLf9GVvYA5W4kv/X21X9FxgcARX3I0hI1zWx/QHY7yTshfxw
	 Ccba+dMKpzt/Xkrm/KD9JEEvaruEkbOStsCjJmoPTxOPHzyA4+uwzQyJh1t39qSFPVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796844925;
	bh=NgQ0sN3pn51biWYCEfUAr5mYZPhj6UroJxLDawsnyls=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8Z7wu/LIM3i5XaNdy6zPpxRuM9GE1j8pwf/DiMTOzKTMbfqw33OGo0mi+3LRRG+Ll
	 TYWvS/aCZ6EYFUB+navFAlpvg82w2E39LNrThEHX03dw57IfEF2oPQ3C8oAgDrHUev
	 GYel3kFwJq6lg8pXc64dMRS2UJEJ+/fly/KCvchpjL7Y7/302hLLfsUweFXEqxocab
	 D9btRffmqlgsf90R4WcvTjZgCw00iEgGWaYd/iCNrXT5deXAj3WjZZrlC7Y8Trx6Js
	 NAckS5wXcOAuMi8aZV4tg4pYU/vcu+0gy2F4ZKkdLo1S7i8xv15csfUIfuon+8PPa1
	 42oWj5n52KLig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BFEB840B92;
	Wed,  9 Dec 2026 19:35:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A8C22FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 19:35:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E3BCE406BB
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 19:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-mYZHQ3VU8M for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 19:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B129B406BF
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=YacjQTa3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B129B406BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 19:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796844924; x=1828380924;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=NgQ0sN3pn51biWYCEfUAr5mYZPhj6UroJxLDawsnyls=;
 b=YacjQTa3cRYxmRMk5FGEGqUdG6bq7hZfPaqJUkjMHodvhC++cZ0eOFf6
 YdJKM26CgICkzBzP1NTHhCFN5wBnoZu+OWwWZ6+4RmGtWDZV3FphNXMJb
 YrVZka8DRegbb+IkmxVxkAOc+Y7UdhJeeR3WL7gEX20k2wTFib8VClCXY
 ntZPqfV5uYv/y0fZzvbU8yCm+69eRAMxxjfeSluVOfIq096NoA7GZKXBU
 BcElEJ2u3xPNQa9OqAt//0O7NeziJFwclxlLnTMl4cKtTp0+OP3RobJa1
 rTJAJDHvpginBQwlSsgqrKZZg3hqVlR47eAblW2L/6LVoKafCjsKe30SN w==;
X-CSE-ConnectionGUID: vSutD/2eQUKoYjY92VLJVw==
X-CSE-MsgGUID: s8BzE74rSG2f/mGtwDe5+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5732860"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5732860"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:35:22 -0800
X-CSE-ConnectionGUID: pdzakreuQ9eOZQ6vxZPACw==
X-CSE-MsgGUID: GwlIBRuySr+c/HOTB3k8Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15187670"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:35:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:35:21 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:35:21 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:35:21 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by LVWPR11MB9907.namprd11.prod.outlook.com (2603:10b6:408:3c1::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:35:14 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:35:14 +0000
Message-ID: <a4165858-192b-4a3f-a022-84d8865c840b@intel.com>
Date: Wed, 9 Dec 2026 11:35:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
To: Paolo Abeni <pabeni@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Michal Kubiak
 <michal.kubiak@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, <kernel-team@cloudflare.com>, Jakub Kicinski
 <kuba@kernel.org>, <stable@vger.kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, John Fastabend <john.fastabend@gmail.com>, "Jesper
 Dangaard Brouer" <hawk@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Frederick Lawler
 <fred@cloudflare.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0047.namprd04.prod.outlook.com
 (2603:10b6:303:6a::22) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|LVWPR11MB9907:EE_
X-MS-Office365-Filtering-Correlation-Id: 315be70f-f18b-4c7e-54f6-08df562b8be1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|7416014|23010399003|18002099003|22082099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261022105027099003|261026140227099003|4143699003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: WUnhtfVO3zNephtFCLwhujknEf8ar/TFqF+BHiOM7bZGFon2EtZOz0b3FLltypHUy872NDu0eW1/d5jtpxH+6IbRckwrOUmnF75iPybBZSq5CHu5HXqYEdqRPrZni70oS+bZ9DtEW1E8X4gDHLBZ63Er+UrhPF+X9JXk7GwB8ef5dfBAOOV0WCfQ7kNYgtpl35yMB16aFO/LfTnCNL9BfUw4CCinqkVlKpvPfq7lvMkK3skJk9/4hvrsfFICK3qxSVOzoaIEgr27urJXdVk922m6EQWq4w69Kif7q1pp08Xs7Tklk1lwVY0spcvTXLDFD/jCRDlqp9dI4yoTeD4rv52a/fs/6Mmvz1fgrNeX5ZDICo57Z1Oiy+ttRg/0JLyW+2ZYnZwtgf0w72NiUEJR+IcXUWT/FPQ1uVohivTDHRMFcRKPAUNtxQZkePIyVJ0Z8zhHD7FPNmGfUcfd9IWqakVcPkAg+9mP6tDTi5zbwiNQg3oyanJM0ihfI8Kd6rvKcdm0MOlOveuA8UR4YMalKSfgm2lDklx9oNFoxeOhZlh0MtVoGExJIsZYk/3rVVmmx/wba9ZLfNtCqQGu1kOlPhSyKOgK2QzxVC4irxQctsy/PH67jH/PfG2GkZx8bV7sa5ZLoJPE3bP6vcZpCunU2U3b0cuD1ftLY6BAuOFc0ME=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR11MB8451.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVZ1d0NyWnJNY1BQTlNMZUlEemtZYTVoTU10RnRLVU9MVm9kcHJDd0s5V005?=
 =?utf-8?B?RThySWY0RjZiTDM0TnE1azJna2EyWTMxa0FOUFRyVkV6aThwY1haS2ZCbWwv?=
 =?utf-8?B?RFZIYURwZG1mc2NhZHNNRzBoeW9KK0NMVXkvNFMwSFpDL1ZqZDFRL1dpLy9U?=
 =?utf-8?B?akRRMmdxdnhlMmNKT21zM0ZiNVdUUHc3MEsxazhHZUVkUS9rc0hrUjB0TTc3?=
 =?utf-8?B?QUYzdEZiTitTeWcvZ2ZJblJ1Z3BPdnp1REwvWXJxU01Db21aN3BpVGlVK1lE?=
 =?utf-8?B?ZTVGM2VYZjFpRVE2c3lLOTFFTDFZUGFOQzRmL2QvZFBtRVJpUmV2VU5uNWVY?=
 =?utf-8?B?WUo1SW5hK3BCVnJvekxCNHRTb3lINVdUY0MrWDRVTEtxT1BJRk9TY1g5b2pq?=
 =?utf-8?B?MTgrcWRnZjVIVnBJcmRnQmdZOXJtdUtWY0FHcjhZbGZQZWUyL3htUGhKb0lD?=
 =?utf-8?B?aG1PWDh2S294dEtLcWNKMWtxMmdFWUR1Y3ZlRG9xNjNzVW5tQW5GZkdpdTVS?=
 =?utf-8?B?MHJhYURjbjhrQmM0VmhHTnBheXJ5Q3VGSGREOHJnaGZqdmtrUzB3cE5NaXo1?=
 =?utf-8?B?dzBzOEZTZ2NFTE1Pdnh6SG5JWlFxVFdMMWJxOHhMcWFZWlJiM3FCTzdLTUVv?=
 =?utf-8?B?eHRhM3RiZ1VaWlRrWndXSUhPUHhLdStSUW9pUm1oVTR5bUZFWHg3bDM0N2ZF?=
 =?utf-8?B?ZXM2NWlFYmdRQ3pzcWpBdHI4YlhwaTBIWUdDZktrR01lSmkrYmFoeThOUW9p?=
 =?utf-8?B?TlE3WC8vcXQ3QmlsOUVQZmlEOWFWeEkwNnlNSnQrTENQUFg0V2RyU1FqQWhj?=
 =?utf-8?B?ZTFQSGhMVG9RODRkLzFTN3BRZFMwZGprWnd5RzYvc3MxamVUbDV2ZG1nNThp?=
 =?utf-8?B?T3ZCeFZ4dFR1eEZLeEJHMml4ek1jbFBKNzkrRWdBS29HZmZ6Rm5yWTBHdTJC?=
 =?utf-8?B?bytPYVBEVVhYaE4wN0FZTEJOM0RTMkNWdmhUdWFSSDg3bDh0U1A2dFhRNlE1?=
 =?utf-8?B?aXJlSTllcmpHYms5aUppenArLzlkSHZEWXNHZHJGbzZ4L3BhbXY1ajhSemdo?=
 =?utf-8?B?anRSQlRjWWxkbFBFWWkwaTlNeTd4aFVReGJQYkRReVNqcDd1cnZGMVdmelFV?=
 =?utf-8?B?aXk1RnJNU2x5WTN4SU1CajB5TTNBSER5ejhZSWRUZUZlaVVIeklHZ3QrWmxk?=
 =?utf-8?B?QVhHc01oVzJMcHlEaWlydkozdGxGSGVVeDBiWUZiMW85TkxyUTFlQ001VG93?=
 =?utf-8?B?RG54Z2JicU5HSVBCQi85dkF4akhiWktzZ1RDR05LNE1kVDhaMlA0ZlhNOURy?=
 =?utf-8?B?Nzgzbkg3Q0hKL3dqMTMxamNWZVhyZm9mVU5XQ244LzV3aFExZ2pXZEcrK1NT?=
 =?utf-8?B?bDdXRVVTRCtieWNQL1lFWFVkdGorNWl2aHBFQWtjR2pNWW9qUHJQVjlyN1NF?=
 =?utf-8?B?cTEvMXNFcXVyQVo4aW83U1pZZm93dkVOa2xRdXVrL3JNU2dvS3pyOGVaeFUw?=
 =?utf-8?B?amFRRGpJMUV0YjY2Q0loOGVXRHdRUitxaEVRQVVuMFdtZ0Zpa2FpV0YzYi9a?=
 =?utf-8?B?bG81RWI5b1NwaGNOVExXT3pUenJhSFVXb1Jzam92cmRTTlNxMVh5YVhYUldK?=
 =?utf-8?B?R1VDMTNra2cycXpraktwendLOEpVcVhHOEJJSFZPQjNpUlhJQ2JvaWQ5Q1dR?=
 =?utf-8?B?TXBjczFack9hWVJMdVhWTjFpQUxBejdCdGhhREJpYWRWNEMzcWFjaHdYam5Y?=
 =?utf-8?B?ZkNNVVA0TnhXNmlLVWo2Wisrb3hvOXhVV0cvcEZ2WlJyOUY1QlNCam9ZQkdD?=
 =?utf-8?B?YUpvbW5Kd2VNMUN4SVdNREF5WnpYbHFvQ2dXcW9YV01BQTRVVk4wdWpZZ0hU?=
 =?utf-8?B?NmNFQ0s4TGxGMUUwTGVGQUczbFBHdFV6Q0xhbStnMkVrUWZsWU0xN0RSSytD?=
 =?utf-8?B?VkpKMzQ5bDNsSS9yNnQ4RmJPNjB1VGVxbEE3Yk1uTHJCNi8xNTBiNDdVS2F5?=
 =?utf-8?B?cmQzL3hrbkxmNk52cERtNGtiVE9tWWdXcExHejlmWE5OMWN2aFZ6c2dVYnVj?=
 =?utf-8?B?ZWZ2OHE3dURhalN0MUtYREhDZXpXYXdraDdKNHZjUmU0T0RwOStSeDc0TkFT?=
 =?utf-8?B?NEN3S0tTZ2tFcS9aY1E2SURvendSeUd5cUN0MEdEWExNWjk2QVFpdzZCV3k1?=
 =?utf-8?B?aDNSSWF2RGFLRjM0bzlPSUd4d1d2emVncDljejdkdlBPUEZTM080cXlXZUhO?=
 =?utf-8?B?YmV6Zkt0c2dSTHFmYXdaS1V4NTN0UUY0eis0TW8xUEdMYk92cjVmTlpaUjR3?=
 =?utf-8?B?SkxtV3BhUzV6a2hwUkowU0taYS9TZ0FiU012M0NGOWk0VEcyNk8xM0s4eDZt?=
 =?utf-8?Q?VRNozKexdZoK1oNM=3D?=
X-Exchange-RoutingPolicyChecked: AwlKn3tWB4TCTt2XxB4gh1PTLvNNmDmpCp3ammd4K8SxDcOsgQpjULad4H5rf235cBzVj9N+xxASCOTbNCO6l365eEkCgKXqmvhyfq6dm4X4VxufllFf0xnY7VcBuJ8jOAYaRtJcLOlVP25WagttxNpnQoKTJRU9nkiHVTZc8n2ytCEzHs08fQWWVZWvlhXC0xR0h9V35tATMC2+nKUoFeX+5LtbQDRqpG8mivkCS8Rj0USJpRoIdRFltsoWN8N2ZiPxXuhgZKCdAC267GHw2VfwO+FdVi5QambFtIlubfqPCxxXDo3SJ2qNOAMU/lQ/125rlJP7I+aScPR9muCEgA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 315be70f-f18b-4c7e-54f6-08df562b8be1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:35:14.3088 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gc4Yp/MH4A9avjE+fDC1Zdm5S/3FBZ8uFG55HkhMRjJ+XXpYPle4DjIru1DUi3q2R6PWQv5N0L+xDLrwaKDqTTRxxEppVXmsc3dP55NmbfQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVWPR11MB9907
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/2026 3:03 AM, Paolo Abeni wrote:
> On 12/3/26 00:01, Frederick Lawler wrote:
>> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
>> NULL when it cannot allocate an skb head. ICE currently clears
>> xdp->data before checking for that failure, then passes the buffer to
>> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
>> find and recycle the page-pool buffer, so the NULL pointer can cause
>> a page fault instead.
>>
>> Leave xdp->data intact on the failure path so the helper can recycle
>> the buffer; it clears the pointer afterward. On success, clear the
>> pointer only after the skb has taken ownership of the buffer.
>>
>> Observed on a real machine. Patch not yet tested on a real machine.
>>
>> BUG: unable to handle page fault for address: ffc0e085fa000010
>> PGD 0
>> Oops: Oops: 0000 [#1] SMP NOPTI
>> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
>> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d
>> bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b
>> 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
>> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
>> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
>> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
>> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
>> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
>> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
>> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000)
>> knlGS:0000000000000000
>> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
>> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
>> PKRU: 55555554
>> Call Trace:
>>   <TASK>
>>   ice_napi_poll+0xd6f/0xf10 [ice]
>>   __napi_poll+0xbf/0x200
>>   bpf_trampoline_6442499332+0x79/0x123
>>   __napi_poll+0x5/0x200
>>   net_rx_action+0x325/0x7c0
>>   handle_softirqs+0xd3/0x270
>>   run_ksoftirqd+0x25/0x30
>>   smpboot_thread_fn+0xf3/0x220
>>   kthread+0xfd/0x240
>>   ret_from_fork+0x12e/0x190
>>   ret_from_fork_asm+0x1a/0x30
>>   </TASK>
>>
>> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
>> Cc: stable@vger.kernel.org # 6.18+
>> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
> As per recent process discussion, I'm taking this one directly
> into the 'net' tree.
> 
> /P

Thanks!

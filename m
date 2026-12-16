Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4C3606A324
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 18:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QFg8EQr9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OAKOKn84
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13D8340EE9;
	Wed, 16 Dec 2026 18:21:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCyN6191dPx9; Wed, 16 Dec 2026 18:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6543D40F08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797445291;
	b=EsMG8baB+kDxIQiydfG/+VFmQtdfH1zGaayfVbGrKQ2k8X4e/wZONHm+pOCXpzm3nXA6
	 ww8YBr9b4ePJxB8NJFpQxPqFBkmXZH/y6RQCzGvXzlyJplp5ME7+R+FfoHTbia6KeoJ+m
	 ey/KosnblgOdmriiecdH0BvOV+BIRG5T9716G4Vsan0Nl6aX++f2i9ZwJ0S037SWnjuQ1
	 +jicaM3b9XsmwLiwBVT9SQDu+HagqDyBQ3918A6uhWPOAMZS3FWoDGMhRYRnH0rlFk0Xo
	 lcCPAfArnkF0Bt1mZB0H9ojNxnIH2Q1e1FKgvAxJYBJ4m5OXi4JzGuaIq/HlfjLUouw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797445291;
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
	bh=ivYEl/waOZNrWd/kQO4cxm9Xfd5KsJDgoEROhDAm9gY=;
	b=Q9IsAQXLsNwLYC3/nItZ6TeBwhMhZm6RjWQEiNdNHhovJfMxY3BlkRhxzQJUwRomPM9j
	 5WJ8+bZxhBUb6myiyzKmizPDvNJL004hoou9t6SVIKi8UJe2ozkv1BcTR/8rboXYqYonA
	 iFq5GLG7IzHxCSfHx2ytDMW7XUa6jbYZrSO46rL0dcHrdo7M3al7GwAa5rAXvoZVKR3sB
	 NsB2v0GFBOx1cOWQlhR1vjtGF9vcsbqAEeL/7SSHdr5QoUxQDKURNoi/WtQkIJ61DFROS
	 1uAMpBHSMoB+C5yTKUCbPY7EDxN8MGchdTD++DMcqKyYKIsH3oA+ADRdDA+sWk04zbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797445291;
	bh=ivYEl/waOZNrWd/kQO4cxm9Xfd5KsJDgoEROhDAm9gY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QFg8EQr9Vzwzo5GDBSXt6M8uAPoKt8C5MBv3qHAmmHS2OC1Bge2b/D4hAu9iDssax
	 4XGCw7vZneI3mH40Ao2b5NpFG9G3GH9NXmp4isZzAK1PXaEWx66Sp3G7JgxsNlbEWl
	 XTZHa5raeTVku4nPJs5L+AbUe9QR3o12bF7xQguBKpcOEVMjusE5mOG4TttomiaH2P
	 OjOZz1l4biK4lCpSyLujzUfexrEoHBRvtuYOlOAs8/HsBXbcAsPJYly4jLEhQ2mwMV
	 yw80dU7HdPnoyNDVlqF1u2QfsoB8/Of1pox/JBwWd5GFEzT2ayT5J1YXEitKch3L0B
	 pGSWA8lCnugEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6543D40F08;
	Wed, 16 Dec 2026 18:21:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D6B04762
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:21:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C767E406C5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d8SaHQMoXfYL for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 18:21:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 67640406BE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.6
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.6;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=OAKOKn84
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 67640406BE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797445288; x=1828981288;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=fxjr0VKbsbE1mii9Ed8Vq+20TIyoBijvdob9sZPGhlU=;
 b=OAKOKn84X49WvcY7eMkmaXQ6u0h5cqoX/sw4Ebp3mFbxP4UB9PbB3kf9
 mvyB5SkVY9JVCu6/OzYN0PhBKcYPIKzHM4cv5DAy2DwiB+jUafZYv2gL8
 bWGFIzwOVe5tkVh5yE40Wrw85jBCcLKP/GWFPMvqmHHfp9AB7w4tPPr8Z
 tvaeNRE+G+FomZnV+ZeKk0hoeD8IAXJ7Mv2ZRL5q70wtBMK2n8MNhjXyI
 +9ThqYAG1KM0MnxdpcXARAYujDOJ8Pzmy1UDlzFrb8NQSeyEow5psrFke
 9rotOaPOtu5xKydA9Dnsa2ErBvHAKKPy+rK2KUyofSLlojp4ZwJQ3huc9 w==;
X-CSE-ConnectionGUID: lCz2Jk74T3Wm7u6Od8q2aQ==
X-CSE-MsgGUID: TyPY/QH6Q/OLuI/tptVeXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="156813"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="156813"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:21:27 -0800
X-CSE-ConnectionGUID: LKdTyRQxR8WWkeOsOe1YCw==
X-CSE-MsgGUID: VtlL6j3aSZKjG2trX/9dUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19402960"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:21:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:21:26 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:21:26 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.11) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:21:25 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by DM4PR11MB7328.namprd11.prod.outlook.com (2603:10b6:8:104::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 18:21:13 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:21:13 +0000
Message-ID: <1ae68884-e280-4e7d-a8c3-9a0b8166b273@intel.com>
Date: Wed, 16 Dec 2026 19:20:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] xdp: make room for skb_shared_info in
 xdp_build_skb_from_zc()
To: Aaron Ahmed <aarnahmd@amazon.com>
CC: <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, "Jesper Dangaard
 Brouer" <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>,
 "Willem de Bruijn" <willemb@google.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Lorenz Brun
 <lorenz@monogon.tech>, <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261214225959.31720-1-aarnahmd@amazon.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261214225959.31720-1-aarnahmd@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|DM4PR11MB7328:EE_
X-MS-Office365-Filtering-Correlation-Id: 5712d734-ef87-4562-0c23-08df5ba15db1
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|366016|376014|23010399003|1800799024|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: LbQCKPcgbidxdJ65DBiulgZ5znLL+g8BXkSAb7I5QssGRate+Z/IN2cwGZE7cn0B8O7UfX6xicjYf8Kmt/jNpDSKgXNSJd7Pm9tnVaiasqs/E8Y/w8rzMnswXrMrR5ZEwM9+VZkyv9WywxytxOkdSwTfh33JJP2CtvREmbvQsn/PURGVgHJ456WrA2JHzmreGO+Y4PV0m1RrYSfeQBQNGTqVEApV1Uhs4bIxFtZXPq7ymbqyQjscOro03fA/FBFAoweEjB9eOSpSIKVbMxvPp9oL3QXuQLtxkgK2HnjyQOYBsRi7qegZm40qqTPneme27EYPg7HPwFyNvguezcPz70cXo0fHBQRZdsrguJeX4WttEpkM9nuZhd3BqkI9/Jm4uEpk2btMj7rBiOEGZYPToAStsGwW5Ki/eP+39V3+IwzqX3jMdmmM/vJXlq5YsKWGoeiAegsN4xnbxLSKkENYiaxQG/PfaJpNqZnw9mp1GfIioGdeqvsP3nU/25//BrOcSZfeBc8VDOAJW3wgPQnpbGEJgCiylBYwT/7wcZnUEnHdICW2yczsaX/9Ou2RKp7Ad1963fF5lv1eVNIwlDKlAzAEawbIrhknlU23OkZ+YfoxQqova2zPmmcuhQIvx/SXrCElp+V+r8scTnSyo19ywgm2RpYfvF+YTg8U+CrDM3g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YzcxdkxJd0RUR1dnM0swcE1sdVRXTFRsRTV6SXh5Q2N6TXZOR04rV1pZd1Vm?=
 =?utf-8?B?TDEvTlNadWRSY3F3MEVXS0t1YkNmdnNFZVNkMUhRVnFROStienlyUXdZbnRE?=
 =?utf-8?B?SU5sbnR1WUx0NzNRTmd3NVNZcTQ3ZWdRQW1nUTdxU1ZzbkJUTjVUYUE1Ty9k?=
 =?utf-8?B?U0xXQlo4QktuV3lLZW1JMkhiU0pLMkxDalZIcXdjSE00Z0dUTU5yMlpMVlNK?=
 =?utf-8?B?bHVDMGthSDlPZGowR2pGTWh0N0toc0lPZFp2cGZabUFoZ3UrWmNtK1VxNkl1?=
 =?utf-8?B?a1R2UmZhYTU4ZUtCOHFaVTRURlVGaVQrZ0x6N3QrQ2tnQ1hobkxGbXFLUXJO?=
 =?utf-8?B?WFFKMWlkSGFJL3gxL0k2NjRkVWovRWU5M3Z1ckc3VVdDL0o0R0RZU1RzYWZm?=
 =?utf-8?B?cE1VK25uSkpQeXRGSGVxeDlRMnBlL3J1NThrQS9vSFBNTU5pNE9QK2xBL2hW?=
 =?utf-8?B?aHA0aTdPTStIUEtRbS9NWk5VWVFFMWtnd1ZjbUNteXZMbzFxWXFiSTh3VXpn?=
 =?utf-8?B?ZlZJbzIvK0VyQUl2V1lxZmpvRWthWDV0eEppTE83eGw2bVhzSFRJYk8wZmNu?=
 =?utf-8?B?UzhYaE1VN2ZPVDVwTHJ3bExVbmE3dERFYjM3eVd3cGtUVEladjM3MmI0MjR0?=
 =?utf-8?B?bmJIUjRsVzQ1bTV2dkYvZUxScUE0dUVjRkoyRS9ZeUtUT2QzSmVuVUxGcVE4?=
 =?utf-8?B?THBoQjdGQXdtZ0hVUjBJRHVEbjNrYjl4WWcvVTlaazBIWmdoUWd6QkRKalFO?=
 =?utf-8?B?N3BYSUFORW5wRXdxd2FnemVYVStZc0t5a3dGczYwSlFNenhEeUJOdWY1N0Mv?=
 =?utf-8?B?K2YzWXhWQlJESDBRR0JFamVZSmxrcHhUdlVLLzRrMFZwVTlXVUFRTWVSUU0w?=
 =?utf-8?B?MG9lSDd1SW1STkZIYmlENC9VMXVkTDlrcHVkUDNxS3c2ZHJpMnRVL1lxUTNa?=
 =?utf-8?B?Yy9qTVFZbmRwSzBYaFBuaDdTTDBEZHhkOWw1OVdZRHRqT2JNS1RRaHBqSldq?=
 =?utf-8?B?MkFBRXhWZzdpK2d4cjB6U3prVDNEMFQ4aWM0WCswQ2JFRUFnZzg1UWdsb09Q?=
 =?utf-8?B?SkhCL3BJYWl4ZTR3VkF6MGgzd1kveklUU1Y3L2R1SEJwYW5tdytpM2JnL1pT?=
 =?utf-8?B?Sm1kWEs5REYxMm5IQjhXOGZxL0hvSklMdVF5OTFqcm9USXhpK29EcnBUWjd1?=
 =?utf-8?B?Z2RramNHVEw0bGdqMlhiajJ5QnkySmJFODM2UWV4OGEzaXlPUisveUdDcGF1?=
 =?utf-8?B?bURpclN0bVNFeFdYRmFmKzZ5RE9YaW9vYjhvRDRFVGYxWVp3L0NRK0xYcWFs?=
 =?utf-8?B?NlJlU0l4RG5aUWxzNHpBYWJrMThOZUJlUDhBV205R29OaEV3SklldlBoZkpz?=
 =?utf-8?B?dHlKdjZiVE9tdEFOS0NRelVNb2Q4c1FVRXFiS0xHVERsamdvUjJRWG50bnJa?=
 =?utf-8?B?V2JMalpheWhNWm5TMVZBK0ZCMjVKSExJKzVaTUxFTy9COEhPWHU0d0xVaE1m?=
 =?utf-8?B?dS9XUUdtanNZWXN3NG5zWEZubVloM2pubDBHMDIzVEpiUkFwSkpKeGVIL1RJ?=
 =?utf-8?B?WkxzemRQRWFXWnFscWNXaE12Zmp4QXdCRy9sN3JqS3YyVDNRSWRtd016Q2Nk?=
 =?utf-8?B?K1lTUEFEdVBXR2h0bGVSKzYxUUE4VU1QU3diUVh0bmtQbDE5dmlFSXNzbDlF?=
 =?utf-8?B?ay9RRDc2cGZMSUxZQ1RHeEtINlFVNUY1OEtJczhXRGNLR0V6T01jcWhrZVNu?=
 =?utf-8?B?M2txMnVBbnZiN2tWODFjamMrczRrSVNmV2RScUk1NGMyeVR4enIxOE1zNXc2?=
 =?utf-8?B?TXVIeEliS29GYkk3T1MwT3BjMXJIVkpQb1A1MUQ0WjVETm5CbEJFQlA5VXp0?=
 =?utf-8?B?UUZQMHppTG44N0k5ZElDSENYUG16dTZyR0d4dEJzM1R5TGJSdWYvWjIwVFdG?=
 =?utf-8?B?WXBKeENlb1BZM2NSRnhnU09BSjk2U3RpcU9sWVIyOGFuUy9FdGgyYkxOOXh2?=
 =?utf-8?B?TUlyZE5pQVNoajJsU1V0VmpLSmRyWjdXaElnTTNTZSs2OTBxcDRrcGxHdy9t?=
 =?utf-8?B?eXZoREdQam14b3BoTE1MdFZaRUpmYlA2bWZuRHFPNXU3czhzVU1rblo4TE5n?=
 =?utf-8?B?bjY0ZDNOS2RoeWsyZE9nM3huWWxTVHZhUFNKUzVKTXRYWUZ2T1BPY0dIeERj?=
 =?utf-8?B?ZEJRT0RxU1dvUWZSNTVPdm0zUWU2TE9pazZqOXZ5UDJKWVZvNHQ5N21tdFFo?=
 =?utf-8?B?STlic2JJWE41V0FTT0hUampaZHcyRU1CMEY5TkF3YXJmVS9YcUFZY0JtQTYr?=
 =?utf-8?B?MWgvai9yNE4yQnpvL0l2K2gxK21hK2prTmFYQkl5MXp2cDZjcVpLM0ZlamtK?=
 =?utf-8?Q?RB4kCrVKD7UlvBG0=3D?=
X-Exchange-RoutingPolicyChecked: nOzk8hcEeJz5tJQasIl+SQ/62wXQMYe/ZAXzqQpty1YdfBkox20TOMHHdQi5gnNfSnDuJ05DsH/WEjyvPvsNU29Sob7Ws3YpM8XlF2EWYk/DWn4T44MxcLOZvufhMoh2X5qvO9J6kwx+BLrQXI1k1KPsmedJyzRNRFyAVDsPU/LMZX+Ce3WoMJot8dYgSMQxDUiQnP6wW3Yqi+n04NuWXAFv2z5Qs768eWNyO1sWitNwBdXexmqm8eRPWejNpfuVTweFlgMp+fPazNkpc6E96W45tzmh1C7oZpIjgcF5Eh0PF9UtT9yOsnfx09S2oCvOZlzbfy21xbl0lcocnLURXQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5712d734-ef87-4562-0c23-08df5ba15db1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:21:13.4569 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YitAexiV/KFGy+bQZryY/X7TsroX4K+X32nena6GYf67EbZSupo684FO2/zAR07OGrK65MJYwHZzJrDqu+7kLxaARshPbLVhTzSwsHIq6t4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7328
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Ahmed <aarnahmd@amazon.com>
Date: Mon, 14 Dec 2026 22:59:59 +0000

> napi_build_skb() puts struct skb_shared_info at the tail of the buffer,
> but xdp_build_skb_from_zc() sizes the buffer with xdp->frame_sz, which
> only describes the XSk chunk and leaves no room for it. With a large
> enough packet the copy overwrites the shared info with packet data.
> 
> This was hit on an Intel E810 (ice) with AF_XDP zero-copy, 2048 byte UMEM
> chunks and MTU 1500, with the XDP program passing full-size TCP frames to
> the stack:

Bjorn has adjacent series here which reworks such cases totally, pls
take a look.

Thanks,
Olek

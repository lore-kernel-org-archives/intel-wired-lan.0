Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70704606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UMivt1ep;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnwS7tQQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4840F605D1;
	Fri, 11 Dec 2026 01:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUAMRf_mAy8Y; Fri, 11 Dec 2026 01:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A063C60616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796953999;
	b=sMAzErY3CluSRhJe3p4jDSTkRkgrGjjw+n3yeikfXcTRzd2KTolbN61xT+TFBfsqS74l
	 y6BsAeVKeED/L1POOt2u7nWj9DdjKZrZv3xH5aTXHERtPaqFcK/crJiXdFH8tj2Zpi3BL
	 Qi3pasCd//Bcv3X2FG+y77nhDpOfHvDVVmxP2/NAqEtquAjA6+rM0cNw9gfDXS9Gx2Edp
	 A0Zg/gf3notr+mt4iKOpEh0NKLvzwIBtlJtAwBZsJDfseyw9FOZtmNVvJaV9Tu4R+ZlbM
	 n6y9rQDRqbEZUGkehNefA/q0Naun3RA74imcrtQU2JN9MrDudSuESdZscKnNzfZrvXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
	b=fmCerbgT3TquFn3dPbBSFjZfFfiWqx6k+/5JpIHcOnVkuna6bZ9nAd0KZLiZZgeJQTpw
	 W4sNJSekh9fh2UMOO2J7/yXwg3qeZKXYWCAN7FYdaGpbvnDid2i7twdquaF7a/W04PyF/
	 rC9Ig0bm7pzKWNbL84g3gYYejo2HHZqdZs1IQeCX8/y1YgwzFJQc8Py6dztHuzYelAl8i
	 vDBMRrpHYbg7M/+qim9NKFaAGgk4YlxdZmf21uyAfpslubGuahQaEbxIspwY7Uh9/t9oO
	 iHyiA3g1C6d6tM8D3CPUyeSvQUou4x9vFNslYpFN78vM4DV5z8uB4n20XdEIzumHvaA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnwS7tQQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796953999;
	bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UMivt1epdjaZn5sPfzvZpuAyRs04M+rw8WWrduej1lVFS8Wzez7j93mJkf/W9O0+3
	 eWzXKOM1vxDHAY4r0rLO4v7nTnSkq/dRvEn2PnCUFefzyVVc3POB3V0HxV74EEs1Be
	 2eQMsL3PqnMCudBoVp9sz4UVp8QX76wi8ZatrO0EzzTMQ7u8q6D/xM87Ovcq/G9NGQ
	 EDNMISTm2lKLAAz0wSOCPdfuZkTFv0PozC2/QqqQGGkVBsDx5DQBDb7w/V+df7YzHx
	 Ob4KJ0P/h0QGwOxh10y7ljfU+9+sWs68zjgKkYnERfBj6ZIyLqpmrGf7jOwplNsaBW
	 wkL136oiivNmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A063C60616;
	Fri, 11 Dec 2026 01:53:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F1191372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:53:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2F88605F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:53:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TwD7RM1gjvfe for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A4DE605D1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=mohsin.bashr@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JnwS7tQQ
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A4DE605D1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:53:15 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386ab9ab619so552729eec.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796953995; x=1797558795; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
 b=JnwS7tQQFSlayzBPQZ94a2ACPKW71FHHT2Mtmu9Om8q3UJfTZyTuqLz21LFOPlzOWZ
 h+09972vsUzdtndTSNnaLe9KW7Bm+7g6q581TkzvGaLfCQuTazyC88ZZwQPHyToMZkjC
 AVMQJyr8m932ZPYGoQ1y03NFLXjeEnlia/RvBDDodQWWYS5t0iQrL9xEvd3zdEv3lrAN
 LoI4mSONkRp5wjyRWy3HcQ1whXXEiBHUIkqaep3rFR5Lf6hDGaIY8c+T7Sw0iwOK3NtC
 nbVoXXD5bOIy3X2vZz3VqiPbRMHr8KUoWwxGPKcNmBjljXSnNjORVlW06FQZc1ILhcPL
 OqFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796953995; x=1797558795;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qbNn6x7aC5JG+MakI6yxhU3GjXKEfwERw97cYaVXqf0=;
 b=L/SDsj/NtzZehxNYPNVtRGSBI2S6qRj53fPRIJ/LuAJDsCwUpc2ML2q3CJ38F1H9xx
 hDLrrlSC184LjSxsSKV1Avcyz4Z+mTTFmyArx7plQW/2eqMpc1ADvMzqTbRC7/A8tufU
 tEOKFETmbWMIxqpeasyv1LPrK727yQ7crcZHqHSqqFuk+S2pSUa15jaRctKBUAbh1oqv
 f2msoD33j5QRPqtrXTCkC8zbe0WksLE0H50qan+vx+sSjmrBwsKFAmP45yrzw9Pv0U3+
 5zjrLpkHUuXTpZCTdcH+d30Opj8GoqtZWXbVdTiJ3LxxGU3H9pWM5agRf0+HMAjf2KwL
 3nGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEq2zo7JpXGYIxMSbzt+2STtPFHUBNbAA6T9FMJyRCo7HAJ+03391Q1bP+HJz6m3ouBs3xe2mVCIg6x5uTLha4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uF+qL/TuxzI10TgXmeTR2XtkUvJoRKPw8BNV3COQ0krzPdaGtpL
 A3B86re8ncVaeHjzQB9Rpxq93c8xV5tdi/2EM4ybNFWYch+Sss2CRA7T
X-Gm-Gg: AZFdTZdDQ9JK3Kul1Bk1X9QIcT5Fme7NgpBKhAvN8LxLp6IHay4mxLrCVihJ70hFzs8
 v5S4ig+BgHRaneEQARDpf7brUTQfupXtSbVlH1C9qSiF19CV88oRnpPL9z9iqJfRgA10gNg+W4M
 rMCYY6VcUznWEw7QoLiXpOeHeE4tLdzV8mFsn/sH0O258yhOId/sInmvKSPbNNDrKDMVg4bzKQ7
 jcxfjXhwpwQGxDv/HYyTXvns0WXGdIuYZ2EzWjEzdpR7losmYZobx9yjENLbpZ+HGpRqrSQ6j35
 Zjzch0wfNxSHBbX7fxL4S+76r7JWO0ZzRR7L8cF9iEeMIAppmLGDLOejMFxo4Uvve8SazJSxNFh
 dhU+dJbnhzpBXAgP3CTfuw6/dCnw/8ls1ktabSF10VU/+BUN6162n5oXy3D5WvoWyqvbvVp6Zbj
 fibg+zkMMiSYyZLTqt5JDdHd2uOviWXHRuymGtTpogn0LZUZD5FQbkTj87eOJi+uLtY1/oufZEY
 PjARYD6NfUggRCa1UdQqC4uTPxnm67sJekTy2Exd66o06VrDWWgn6oCOcjsghOaffClP5hGYoY1
 7IfJuM7g1w99APl8MKwr9BeIV5TA6vPnPBFa8hPVoj2vty6yCpzahtnfQL98rrYqGQ/yyaB+7vy
 +9KcUWpD6
X-Received: by 2002:a05:7301:5f0a:b0:387:217d:98d with SMTP id
 5a478bee46e88-389e3642b72mr1238890eec.32.1796953994933; 
 Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1151:15:18db:c1e7:4974:be38?
 ([2620:10d:c090:500::4:183f]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e773d18bsm531944eec.5.2026.12.10.17.53.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 17:53:14 -0800 (PST)
Message-ID: <48a27e5a-829a-4a25-ad9c-9da165bbaaeb@gmail.com>
Date: Thu, 10 Dec 2026 17:53:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 5/6] e1000e: add XDP support
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
 Matteo Croce <technoboy85@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Nemo D'ACREMONT <nemo.dacremont@dacremont.xyz>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
 <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 3:34 AM, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Matteo Croce <technoboy85@gmail.com>
>> Sent: Monday, December 7, 2026 10:50 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
>> David S. Miller <davem@davemloft.net>; Eric Dumazet
>> <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
>> <pabeni@redhat.com>; Alexei Starovoitov <ast@kernel.org>; Daniel
>> Borkmann <daniel@iogearbox.net>; Jesper Dangaard Brouer
>> <hawk@kernel.org>; John Fastabend <john.fastabend@gmail.com>; Mohsin
>> Bashir <mohsin.bashr@gmail.com>; Nemo D'ACREMONT
>> <nemo.dacremont@dacremont.xyz>
>> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; intel-wired-
>> lan@lists.osuosl.org; linux-kernel@vger.kernel.org
>> Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
>>
>> Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
>> XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
>> buffers.
>>
>> The XDP program runs on the xdp_buff built by the Rx routine. When an
>> XDP program is attached or detached, the interface is reset, so that the
>> Rx buffers are reallocated with the headroom needed by XDP and mapped
>> bidirectionally.
>>
>> As the hardware is always programmed for 2 KB buffers, with jumbo frames
>> enabled a frame can span multiple buffers, so XDP programs without frags
>> support are only allowed with an MTU up to 1500.
>>
>> The device has a single Tx queue, which is shared with the regular
>> transmit path: XDP_TX frames are placed on it with the Tx queue lock
>> held, and the tail is updated once at the end of the NAPI poll. The
>> buffers are already mapped by the page_pool, and are returned to it on
>> Tx completion, which is skipped for XDP frames when polling with a zero
>> budget, as page_pool APIs can't be used from netpoll.
>>
>> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
>>   2 files changed, 319 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
>> b/drivers/net/ethernet/intel/e1000e/e1000.h
>> index 41c96edf1a9c..b11b0bb38d5e 100644
>> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
>> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
>> @@ -126,18 +126,26 @@ enum e1000_boards {
>>   	board_pch_ptp
>>   };
>>
> 
> ...
> 
>>   static const struct net_device_ops e1000e_netdev_ops = {
>>   	.ndo_open		= e1000e_open,
>>   	.ndo_stop		= e1000e_close,
>> @@ -6593,6 +6893,7 @@ static const struct net_device_ops
>> e1000e_netdev_ops = {
>>   	.ndo_poll_controller	= e1000_netpoll,
>>   #endif
>>   	.ndo_set_features	= e1000_set_features,
>> +	.ndo_bpf		= e1000_xdp,
>>   	.ndo_fix_features	= e1000_fix_features,
>>   	.ndo_features_check	= passthru_features_check,
>>   	.ndo_hwtstamp_get	= e1000e_hwtstamp_get,
>> @@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev,
>> const struct pci_device_id *ent)
>>   	netdev->features |= NETIF_F_HIGHDMA;
>>   	netdev->vlan_features |= NETIF_F_HIGHDMA;
>>
>> +	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
>> +			      NETDEV_XDP_ACT_REDIRECT |
>> +			      NETDEV_XDP_ACT_RX_SG);
>> +
> Is NETDEV_XDP_ACT_TX is missing?

I believe NETDEV_XDP_ACT_BASIC already covers XDP_TX.

>>   	/* MTU range: 68 - max_hw_frame_size */
>>   	netdev->min_mtu = ETH_MIN_MTU;
>>   	netdev->max_mtu = adapter->max_hw_frame_size -
>> --
>> 2.56.1
> 


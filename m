Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C73606A334
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3JLhJvnj;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=JtQqq3P3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F581605E5;
	Tue, 22 Dec 2026 21:30:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tuq6sd8jB5BO; Tue, 22 Dec 2026 21:30:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAE5B6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797975033;
	b=UqM2c3ODMKGVZLjnKHSuKb8wfrd0mLntS5eY/eO3hTJefSRjZ2ohB76ZKVh/BS0TAvdu
	 qm8hgHUJfNyQPx+KNebYl97sw3dySbJC1p6d7OGNWoas3rtZS6nFq68rRv8SXNMHI38rg
	 1XODSnZg+ndDszhevd0asVuzHgXHN0nOz3jinGEvVQb2rm6QkZePIqWHyxiih3l5Krh1M
	 b81ddBPUnqKcwLC/pGptbWOElG78uVoiNLzxC8KxNelA2qrDltcP7EKk7ocQEEgiZxrl2
	 eARM4IetJH1VZNm0k4bxLrluircuQ0e5qT/7sU/tGiFZyrvAN2EBFeOR7WcFCxB+s4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797975033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
	b=Bir1EP1dhGOTBw+ADDRohLFyaMwbV09FHcrr9ZVYpNKlnGRZ2HADemaUt/VhlZlEEFGD
	 ymQLASZ3oHW3TJzR0gE67miYrK4b6OC8+4+7nb/IlseWd2dOEUpPGoXvmgyCf/wuf4SAB
	 y0ENpBgxFHAktKxeVOx8oZjYthVhLWN+eoXiF9Q1cIesT9XZQFpbSodITd26aL25Ut0Kc
	 Ik5e/1KTHjHlKUV9p2QWm0xCZlEInUzYS+cv6pvcKWgzhHlDt6x1zpVcmW6+QAqOLHWz0
	 mFEJEcMAIsXDQD33TBSl19i9gopioaUC+xx0MhQdljPbg+RkbRmQohuOxIYE6um4PSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797975033;
	bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3JLhJvnjj47cBFry2z0a6yF+NELGSLLzHP+cYiURN5sl5fPbVbq2dLkhp4mYPfJXu
	 vp3cWJvaLzU95VkB+4kiiJC0pJ4KoKQVKUwZk7eiP7pDCuGISXWvoN//AwffDC3TPJ
	 tGtDEDAaj3sy2oAIHMBRAXy+/jU8NZ0S894bArkxkXm1/Nr0qc/e9Oc7iBQYUeA8Nn
	 d9TfL+Rdl2qipTf5au+LpDdSJevjHc1Xtg8EL1V2Vs9zNnp3lSQmNAA7Re0LJqJUr2
	 Btq40ThYECGKOkzzUvpXYYFT5GgHvE39ynhNQjMG9SE4QVn7aBxMJE5aVjbbRuTXv+
	 WfSaSUcuxrdsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAE5B6078F;
	Tue, 22 Dec 2026 21:30:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 07F84105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:30:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E753080BCD
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:30:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psttWBf_6Kc5 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8286680AEC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=JtQqq3P3
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8286680AEC
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:30:28 +0000 (UTC)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so8697585ad.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797975028; x=1798579828; darn=lists.osuosl.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
 b=JtQqq3P388duL3iEnhEym5Sp590h9y/S5CsQl+MjhCVg9QBfV/gqZ/NVLe9saiINuu
 iwZggjsfSt3K1gnxCqYqoCH2vH4/IXHUfdTVXgIafAmiiIoSotkgnBCWfq9RRShOgt3o
 dX3JaNoZCE5omyQGF51LQl2focSaXmx2SfOuNW0m1+qUw5rtlcNc2izNxGcyxZFGhXtM
 8+1ir1KTjzsZK5XtpvSh/b0s6mug3WYIoqLo8A76TVUTjIiiVZPK+yVXDwmDHBXkr9U1
 tkpDC2KzO6eT6sjULgzGCYjbsq7J82C49fJsXfPGEXGxJGCSwAtusehUYfd6X8R5E5vX
 sPBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797975028; x=1798579828;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
 b=p7o2y0iQ9lA+1liOHrAZLHkNAS8Sd2nPRqnedA6kWM/lM85sSHpNlWQ4GEWOYSGtWY
 o0AV0+W8ENeITmBFAen5eGGnVINZqd6NhDPP89hXi+NuiSyOnkeu92nXpFE9HvSJjIxr
 rgBOaWb/6wuQSfVC2Xzn6yMrDZkc0NBVUI5BtJnoouTyoF/RxDTr0sH5ttqbRyRJBG+d
 jCgsMhUgg7Vq7w822+3IqGr/GYi62Chu4aAENX2b9oJU2Qo4En1YXeezHfjrnpwg5IRm
 3mOkbRfwB+1nJA675UdeG4PHWwmw/uVvZhs1yLUW0cLlM0yxohQgbFYd/Oz3kydqPwfH
 puGg==
X-Gm-Message-State: AB4q+uGxs21TjrD1zPgPnBNDIgqavsc7ieP70XNgdI1yDIOqAUaxNNDA
 iO3XV5M0sgri6MO8U51smnE2aawHctENKzGJRB6h2C2qPq41x52a202EQ0l5d8qTMrY=
X-Gm-Gg: AZFdTZdeYkTDyndVXHUNVyfh/q61bf0URnnsO2ACPKZAuM3Gh/b/EkRe0KYeSUwstL1
 lkfnVN+MappHQaeH8rVtfiDhatXprdAkYR8yHZTIhb9+mWFYas8DZ9Q5a3Iv+d/yfNjfAZ65LfH
 soLebyqY9w2UTthJ1+SOPr0yyDE9lx9qlaBOfDdNjlYptcp0DJzAfEYFFjNU+eH7yTGrJbDL/Tv
 pPTNAiLIlEZ6xTDtPT4KMW1+nnlaQngBWN5neZ7svvf7vs3Zs1JtiYl2sfAzF4ke/4djud+5P7X
 eSWDaL8oXlMQ3I109urTPl6aQSOETX/mDRFQEtouVb1BlSFiYCSBWMW4Fko3qBENkl68e5rDsSi
 u/1n1JpWfF5O/pSpyDna5Wt2QHqaRqdldUh68liXs45Cqg9raf4U0IeH4FTcon2iVFm05zGH966
 YI2HEtKmhXWIO1SHsW9Hw5E43jnzuH8ZQKTOICm9uYXet1Yw2d36VTyaEEKWPDTrT43OzzCB9ML
 pH5S2H2kLOcFnkrUyTS4BchiCUVLbgTjQ0S24GY8yhuhv8CSP5YOI5kKyXIsS4osbEQH30KOiox
 dgI1CqRAwGTaW7ChECSJGzm8K+PX3D+hweLhQsP/66xyK2ScibGoTRxrZQdHxrw+HylNlELwI4W
 BJ7bqyTGnCRy/AgAo
X-Received: by 2002:a17:902:ce8b:b0:2ed:916:2a98 with SMTP id
 d9443c01a7336-2f7723893b7mr33270055ad.45.1797975027853; 
 Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net.
 [75.157.214.184]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a21297asm22821415ad.18.2026.12.22.13.30.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Message-ID: <63a2527b-5b7f-44d2-a400-2e07268cb947@t0.technology>
Date: Tue, 22 Dec 2026 14:29:01 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
References: <20261218190250.53230-2-gsmecher@t0.technology>
 <ayrIr4DPByXTjzfl@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayrIr4DPByXTjzfl@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maciej (Björn, Willem),

On 2026-12-22 11:59, Maciej Fijalkowski wrote:
> On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
>> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
>> and the NIC uses the value left by the page pool: 3712 bytes instead of
>> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
>> for the shared info, where xsk_buff_add_frag() can overwrite packet data.
> 
> I think this description is out of date now as we merged Bjorn's set where
> we move the skb_shared_info storage onto xdp_rxq_info.
> 
> https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/
> 
> Can you update the commit message accordingly and send v3?

v3 sent (to net, as Tony asked).

I noticed that Björn's set [1] doesn't seem to be in net. Patchwork 
lists it as accepted, and the bot reported it as applied (4c75f44bd87d), 
but it's not reachable in net/main or net-next. It may have been dropped 
along the way.

thanks again,
Graeme

1: https://patch.msgid.link/20261210075229.2611142-5-bjorn@kernel.org

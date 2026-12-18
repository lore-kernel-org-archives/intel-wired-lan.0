Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDFD606A331
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 21:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CdY1Au2p;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=RyqIPd1O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CE95825FE;
	Fri, 18 Dec 2026 21:22:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ipNFsr06KBx; Fri, 18 Dec 2026 21:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5372825D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628962;
	b=bw7DJCxQiAigMgCgWB6nW1x8qM2BVHQJ9u5h3EfJXOeSfipqa5o/3cnS63XIOW0dtDa0
	 GBs7gFSP7KrQMCXoXnfOFLMN2Ef1ywfLzYWuspoK+cXJGAzDAshskDxVnS6xZrnLdnkDk
	 JmtQxblAHLNNpYb/1e7k7k3VJwmKSgrNgb1tWggw7Q/kzsCtcvX6RUhQJURNAFMBGnyk4
	 XVpWZG9eOsZaTlI+qtC60RcUV/PdBuYQ5Q2OerHwJuxbXRhFQv000GJ/7BJW12oPIuDIC
	 HZVGiERy59uBRrkUSDIpljQKkbsNf4d0IuO9NJ/DTF0rGNA5sYzUTQLSmL8XV3z4zvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
	b=YMs5Oti9KLqTGHmEGsFlUFTpikW/Dv6ro7i/7vfIvmtU2CqpOf8qODXwwiWLgn2X6OrL
	 ZNAd9hDygPQ63SP4K36jBF61XKODGql7tZrV4lhJZGMPNaZgN/RhQI3ATziPoycrTSgN+
	 BNKrM6mG6I8tj8rza7DX8TqvzpEHI0El6c4Nre6HIfJtcUyWms8pF5bRnsUV2F7rNOUK6
	 5fGWIEmLLTVNLAPom1OyratVfUa/7Mv4BqBkZpu2t391624QBK/u+rGJwGYRjKE3ta3Ua
	 xAKs8eob82KfFl6yZVoAeTIy6jVI4H11gA8hCsRftBr4WzTt9claxUUtBZBShSXSN/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797628961;
	bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CdY1Au2ppk4Iog+DehjPiQ23DzfGt7VBOIVwyns4rzUgYA/46o8eDeDQjPfVzqYOs
	 kp3QNnSc4uZ+r1eJ/zDrkEBzaSzPrnk/mKfgUcuZ++zhGtUalmJIJDaDPrsi+isaqR
	 d5FBLe1yO3iZFDSFvk2ei+0zfVG3MQpjwjUpcT5lw2bT/zZP9hQ+TNHp495BnPw2Dz
	 RdPH/U1Y2+Bi12xx+IA6n2A3Hh5jUfnd5nwWHYfMWBonEeDCQMQd2Dl3nWWgH762qT
	 d6a5G2Kdb5DAa1PbUPWYUCjCI7vkTts4CfgkH1Uua9PdASXDcSPdZTUSejZVpZAGnT
	 w9K7JnwvLmbzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5372825D3;
	Fri, 18 Dec 2026 21:22:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E973364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:22:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 847154111A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:22:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HxxhH4hhnBu2 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 21:22:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3B7540D4C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62b; helo=mail-pl1-x62b.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=RyqIPd1O
Received: from mail-pl1-x62b.google.com (mail-pl1-x62b.google.com
 [IPv6:2607:f8b0:4864:20::62b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D3B7540D4C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:22:39 +0000 (UTC)
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f02f04a426so17478525ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 13:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797628959; x=1798233759; darn=lists.osuosl.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
 b=RyqIPd1OpyRW4uNrGWt8wun/01jzZ8pDW4pL+EjjKgG2/oLVINF/T0pxaiDqyfYX7t
 1LLOrW698T6TTmM7LhnQT0IqlNyrPaAAIGijilS/x1gKDs5Cgng4dxhjNPwACRSgPQkp
 sF8Y4OnEYXGR1WiixeFxmVcEtpXwhSCT0wdACcB6uRqF3I2r+6+IFJHvwg0IfNpEQS3c
 xbG5GcfbYYKPfDxdyP4vaLLpJ/HoQTGpIycpnk4P+Evf7qIfK32UUNWtUofayAfoCmRv
 btFjrF395a6oYSD2C5f2ZAnfGRl2Pvf02fLqqtLQuVY8QXc9NIB4448urN2HYwdbecXr
 XRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797628959; x=1798233759;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
 b=CfWqVgoYmO5LN4+NLcyFN0AA9Gp/FWrm015gZabnvo4gLUSeRE/tIM5D9L85k1n+Tj
 RUNq0UJYShOZx5UllSs89934G41WPQFNCJYA7RqejmpueNPW0Ky42f+p3ZOFnUEu107e
 UX3PPR+fmDY7vo2xNxi0yn6RQ4BuoVSt4YcK3KIxHRq4TCNakoRKYjwSriN5UR/A30p3
 o12kRjsYDiDusEdAlxmRrhS/1jso/SfL2982rq+9eBMJSuZ6NPkondqyejPs36j6+Wv7
 QA9wSFILvv4+jdCWtuABhJ7M40th9LP34IFjjbEw+DZV6UcKAKyBlNQm8/lVrCC93zSt
 hBcw==
X-Forwarded-Encrypted: i=1;
 AL+hErH4VTU0tB6TF+lh1gE2b3fa9+Dyd2wNmJNVIQaNNuDB1Uqv7scXTMClk+5XqsO7sM6fUR2tnQnYXRWL4WJka/M=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE97ZyGh2+32xoQG3v5BxbbMW8qvcIsf9dxBHrbNFGaAkJBWbbH
 UAPU25liYQCXoxty9zM2bGACVQf4iWJKmkPTYzpPJlzNIHpffP70bTjBnJb5DpKDMh4=
X-Gm-Gg: AZFdTZcMgaQHdsyGVd2LWnxS///9A7L7F57OaSBOr6uzjDspHFM5xX/U+mKDR8FQWWa
 jCxKcpHFujfypoFJDz1NCwJVA7Uk+9ioS629aUOP6pLi3bQwxRJw6VUetE2wO1u+PvotTGuIsvh
 E3gmOgMCUjCoXq0vRaoYK1Zxm7HynXFQbQRJ9eMoPNrJYKZthS2P9GXf72TKnwH/lVTmC67Za5z
 nexgFGA57ofJcVHPm/4tVIP/pdI4nElJu0kfqWCiez7elBuar9z/vkODX2hNqbZys7uB3itZmyc
 1Jz0DfjLo+SnA7EK2wnaSOlpC8uQO/iMoeHt5HioNvlQptbURSl0kbukZP1qXgX+gLwzQ33o2/F
 SC19FvuUkOx+jcnCeODK2du1Ydjk0WgMzhryn1sN9xldJEte4adCvzGfT008X2K4WM5C5KqQ97D
 1fFPc5jsk4RYdScgp+5+pAI5DWfN3axDWP+ikn3MEqGkE3v9vea1rOtWfY5xwmlI7m7KJdMScAx
 0v+BxZIJUbcAwG1CQ/PVrCR1uUOVreLk8kTu/zHSrrw2ZqcWOBhZ1umy70I0gUr+Us376oWGsBg
 jiVb7J2kbaiD/sTZdJEVIairDlZZPLuY18LXixqYg3MQePxXmEjzgiBMKp49nMndiBX4sC+FpXd
 tZsuuKPjPJEB5z6OK
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id
 d9443c01a7336-2f56b66a378mr28863545ad.43.1797628958760; 
 Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net.
 [75.157.214.184]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc6ac6sm101932605ad.62.2026.12.18.13.22.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Message-ID: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
Date: Fri, 18 Dec 2026 14:21:10 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
 <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

On 2026-12-18 13:40, Joshua Washington wrote:
> On Fri, Dec 18, 2026 at 12:30 PM Graeme Smecher <gsmecher@t0.technology> wrote:
>>
>> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
>> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
>> copy is leaked. Free it.
>>
>> Compile-tested only.
>>
>> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
>> ---
>>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> index b4dbfb1ba39b0..d40aa660325ea 100644
>> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>>          err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>>          spin_unlock(&tx->dqo_tx.xdp_lock);
>>
>> +       /* With zero-copy, xdpf is a copy: free it */
>> +       if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
> 
> I think using the mem type here is a bit fragile. It is mostly
> coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> its own problems, as pointed out by Sashiko in v1. I have some fixes
> prepared for those synchronization issues, but for the time being,
> perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> cleaner?

You're right. tsnep already does this, and both gve and icssg should do 
the same. I'll switch over in v4. Are your synchronization fixes coming 
soon (and should I wait for them?)

best,
Graeme

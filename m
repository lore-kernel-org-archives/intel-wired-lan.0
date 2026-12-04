Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17B6606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 15:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e3jGDFrk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azGg9eFV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8FA261BC4;
	Fri,  4 Dec 2026 15:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWQhNC5zB_T6; Fri,  4 Dec 2026 15:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3670261BE2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796398674;
	b=G7eeG5Ildjp4YdxODwggUDb1OMBAyiT6y/GpDmm9phWs/ply+sT98/UjnoPbcFvcHEPw
	 R4Kq19sTgucARszxh2XCS0yz82IwdM/Ve4kOTNj/iviM65g+oYVjaluVNQwezAezpVYgs
	 dnODtcSFBTJW24cE/GKex9seabxOjO8tQeLLgtzmllUmPbWzkJ/yocefUj6r0eddR1gSR
	 WBXbJgVNoKxKNZy3dtjV6+XcPVRmZTWXXuqP5RCRtjQWQ1ksYWcWse3tijfOhHtqZSuHp
	 3b8iCYjP4Sgez+cgqcVK9y8jE+COa6IMP2mm8H4fD5XrUG0BZ6ktcQET5XqcpxULsyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fil8s+9NUvq2gzr73ConQZ18hWseLTSFJOgR4KGbBLQ=;
	b=KhEmzYBTJohzHeJnr8GY+lNTWjk+XfarDIufOLyJ5J+8yW5URzHPpdPBUHIUsKrqcX72
	 0feB0CT5cjplbABZcjAa2rQigvuHpafPj/fZ6YU/SoVYAVo2mg4UVQnrWLz94E7jeMVTk
	 ejlMvzMrUUowrhdNbqwooIgALqwzqNVIbY1BUW55GUaDcdPU/Ne3Y6mb/LOm+Gqbh7jLk
	 yGdCRdcDvFMFK0iGez74jUzEGPDP4Gyw9zi59cc7O1NMug9JUJfoAebpa/t7EHtEdx8on
	 4r2uSvYsezS8epI4KQHqWjUtVAGOzbiH9mN4fMJVvLgjuJAbaAiUylNN/oMHPi4Z4VA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796398674;
	bh=fil8s+9NUvq2gzr73ConQZ18hWseLTSFJOgR4KGbBLQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e3jGDFrkUuJknPXoXoT5ZxnhJJWkM2aw6Bwk8oVprlpNYPySZ3dUqJocOrCwk+nNt
	 cCFh/pvsid+gQNC/PppwAESuYPmP61meJBTSpSr+GgBYI2HnU5zWko27P2uLP21HJT
	 Z+1/W6CI54JIBrPxKfIYTHwozqB4srEhlC3dO6y2QrW+WzumCRvaMBLA7ifsFL9PIk
	 XLlxPAH30ZCnFUoAd0DRvS+ysWO2fdkkJ5H00ECE5eUxu9PMxBCu2v/lKozKjkHjjO
	 nLvGhhiv/zt2/Wb2/uHqzf23KTloz/NRVafajGfZiulkx0EnKspWOwFFEyTi0mqcnO
	 sx0y8bzsOs6lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3670261BE2;
	Fri,  4 Dec 2026 15:37:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CEA0E0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 15:37:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5A5A540C4D
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 15:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ojj0PQzVUrK for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 15:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C4F9240A45
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=hawk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=azGg9eFV
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C4F9240A45
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 15:37:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F3F14074C;
 Fri,  4 Dec 2026 15:37:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967AE1F000CE;
 Fri,  4 Dec 2026 15:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796398671;
 bh=fil8s+9NUvq2gzr73ConQZ18hWseLTSFJOgR4KGbBLQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=azGg9eFV9xax5oubUfiD4wMqMtS8IvluwSmrFI8Xutv8pydLPmVuwEzl+Yt0IqShq
 AR+vQdVYFzOnUr2dEwcPVMaCdaqoALsL6w8pEtbO/RwC/p+YDI3be+/vNoETZrr96Q
 +UgexpZdiAY/IOyiiAtFdcYCNZP08mi2F/q0afoEHvemBiOXJMXX9mApT4I18qPaI1
 9yDHXlTt0y6Ky2Fvozv3E7kj0Azx/JzD0n3QSXV9g+WY+gAFLi5+X4gO0ZqpKBsXQb
 o55thEAfjDg4Yj/TaYPFrhhYiiWERnI0s+cMBV80liCLKEdmyLAVhfF/7KGrKKiNrw
 z7m9SPNCGXQnQ==
Message-ID: <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>
Date: Fri, 4 Dec 2026 16:37:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak
 <michal.kubiak@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <axLapClCVubkBxg4@boxer>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <axLapClCVubkBxg4@boxer>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 16:22, Maciej Fijalkowski wrote:
> On Wed, Dec 02, 2026 at 05:01:46PM -0600, Frederick Lawler wrote:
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
> 
> Hi Frederick,
> what stopped you from testing?
> 

This have been backported to CF kernels and is currently rolling to 
production.  I guess at the time of writing this was true.


> Besides, nice finding!
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>

--Jesper

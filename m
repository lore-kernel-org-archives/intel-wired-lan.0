Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A7606A690
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HwKINpg2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8xZf2zt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFEF740704;
	Tue,  1 Dec 2026 07:12:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RaPtrnk3ioKE; Tue,  1 Dec 2026 07:12:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38BBB4070B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796109132;
	b=Si0EU+QjfBKdYD8nCXe1uRGZ7VLOjcJvLG1ULUOJ1ufjpRD8GZkeMwWcp03Wy3wUXm3n
	 k3kHU4h6xT9vi72+26d7t/qm/M81/WvWmS/Y2rlMr3qHATLmK7aQgS42AZMCCsOxO1CE3
	 uWWgvKjBeYvTCmtidrlMaMCU0u7iKNJ//EmtjVnJbxraP1WIks4QCf1N3ut+W+QiKbOn+
	 7oNyIQORF/kCrOACn0p6ORe2PLCpy2stSLvTll8UCFjXwIIpAS0TZmyiqhKgPcBIGTUcS
	 AMiKArbDQPVTxnrrJK5nzGy0AowmbpUBk4aX4hjT7XDrA8DiPOYI4aUNo7qTyiroYBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109132;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Z3M3ljZ/epHwVmcyPj4jXphHCTQSBEHbofYsMdEZmCc=;
	b=ZWMk6uqeNtmODgS+cUEPQz3dbF5LR8fkCPCsCEeZtaxck/2ZL5sr+6dyAhDTG7JXMsx0
	 bTaWU+u5+Q0rqJBMCfl+/0Noi8a38JF++3YjFiHzdo4gUjzQWmleCYKEmd9HM4T2JYgys
	 qUEdOzYJ5aeGLTadeVV90Va32v8eBCCIXLqD6UCibzhkN4Dw2XAXPxS8QLJszvkT5Y1kd
	 /a9lrwpQ26H5uvialTflaTE5fvlUuLA1cR2arWjN7kXDt3gGR8erMTgUq3EowK5vVSW1T
	 v71Ep4HsLN5Uu2R1N9hzbvKIiLrzmccWSVAhv13VIfzoy0gBp+moXpJT5lsuwxGXpGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8xZf2zt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796109132;
	bh=Z3M3ljZ/epHwVmcyPj4jXphHCTQSBEHbofYsMdEZmCc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HwKINpg2fuTcVT6TvW8fAjYcUKzuVT5+Rm7wW6A9rQeH6fuh2G9GzXKOERIWbHgf5
	 fiA3SGFSqT8WncxWWfqdof/rBOMMJLWTHMXnotu5/QsNnlg/pHfSJk4ASOpKIsLZI0
	 3aUwgUyCx9vVURGYr09uPjN0p1zHYgslrR3eYvwXaCd0vzkHbGoaaADk5+wxpdgxqK
	 BzIgb6ZhFXUQ2tuoNW0qQE1EtBP+UE50b2g1IWBLNTgCkF8L2B9bFVy6068kNuQ6i3
	 ymvzDqr1SkmWu6RotmYB3fPIc/8uSvs4nBzRXqidxIDff0zbQn6/H0WIL1UW/UmVSv
	 2GMUz536Q5L8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38BBB4070B;
	Tue,  1 Dec 2026 07:12:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 16EDD325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:12:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0B8EC4070B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:12:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id le3KmhAhlLTs for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:12:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 547AC40704
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=l8xZf2zt
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 547AC40704
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:12:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 51CBB42E9F;
 Tue,  1 Dec 2026 07:12:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC841F000C1;
 Tue,  1 Dec 2026 07:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796109129;
 bh=Z3M3ljZ/epHwVmcyPj4jXphHCTQSBEHbofYsMdEZmCc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=l8xZf2zts/Kv7Z1s4VaSBs5WfZvxWveeOROlXqTIVw9q5QpDehyi2rSPTiMSqxbNE
 HF2W0oTUb7StCvpJgnWm0Fh0/9nvja9iqITKN1FsyrHvHLcFoL2et8Czm9i8cOLwTX
 hFsUtqt15eIkft3SWZ9z4KKxNWBjL/kCITKLAvE/Zr6nARhfRPtWRorEN/ftxgccxB
 uKjQwuhGZ50acC3FtjfA3Ii5IqnqXrFEDmS5dnczihrzrU9bJjqzssu2eQ9SPD0fOz
 Q+Z/x8a/zFLRrsY8i3HLQBXVe2FFHeqJi5FNSfyjR8stKAG+vDyFpmLRxZfi90QLME
 LLsB/LFEEnwaw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Tony
 Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, intel-wired-lan@lists.osuosl.org,
 =?utf-8?Q?Cl=C3=A9ment?= Lecigne <clecigne@google.com>
Subject: Re: [PATCH net v2 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
In-Reply-To: <d260c8da-e0b4-438a-b77c-d3f2c0e01e3c@intel.com>
References: <20261130123737.125432-1-bjorn@kernel.org>
 <20261130123737.125432-3-bjorn@kernel.org>
 <d260c8da-e0b4-438a-b77c-d3f2c0e01e3c@intel.com>
Date: Tue, 01 Dec 2026 08:12:05 +0100
Message-ID: <87mrqpzd8a.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexander Lobakin <aleksander.lobakin@intel.com> writes:

> From: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> Date: Mon, 30 Nov 2026 13:37:33 +0100
>> diff --git a/net/core/xdp.c b/net/core/xdp.c
>> index 1d679e8fd649..33a6740b411f 100644
>> --- a/net/core/xdp.c
>> +++ b/net/core/xdp.c
>> @@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct=
 sk_buff *skb,
>>   */
>>  struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
>>  {
>> +	u32 size =3D xdp->data_end - xdp->data_hard_start;
>>  	const struct xdp_rxq_info *rxq =3D xdp->rxq;
>>  	u32 len =3D xdp->data_end - xdp->data_meta;
>> -	u32 truesize =3D xdp->frame_sz;
>>  	struct sk_buff *skb =3D NULL;
>>  	struct page_pool *pp;
>>  	int metalen;
>> -	void *data;
>>=20=20
>>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>>  		return NULL;
>>=20=20
>>  	local_lock_nested_bh(&system_page_pool.bh_lock);
>>  	pp =3D this_cpu_read(system_page_pool.pool);
>> -	data =3D page_pool_dev_alloc_va(pp, &truesize);
>> -	if (unlikely(!data))
>> -		goto out;
>>=20=20
>> -	skb =3D napi_build_skb(data, truesize);
>> -	if (unlikely(!skb)) {
>> -		page_pool_free_va(pp, data, true);
>> +	skb =3D xdp_zc_alloc_head(pp, rxq->dev, size);
>> +	if (unlikely(!skb))
>>  		goto out;
>> -	}
>>=20=20
>>  	skb_mark_for_recycle(skb);
>
> I'd move this call to the bottom of xdp_zc_alloc_head() -- kmalloc'd
> skbs shouldn't be marked for PP recycling.

Thanks for the acks, Olek!

I think we need to keep the mark here. A head from kmalloc can still
carry pp frags from xdp_copy_frags_from_zc(). pp_recycle applies to
those frags too, so marking only the pp head would make the kmalloc case
bypass the pp release path.

The mark does not change how the head is freed. __alloc_skb() leaves
head_frag clear, so skb_free_head() calls kfree() without checking
pp_recycle.


Bj=C3=B6rn

Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F73606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 14:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MgtDHegw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze9Fk5Et
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D30E780F45;
	Tue,  8 Dec 2026 14:37:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L1zYE_9B-13B; Tue,  8 Dec 2026 14:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3804A80F70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796740641;
	b=Q+/bG1CEJ6sRLgx1gd1DyKcxWOvOkYz/BaqXH4foHsup6zhU0MTUlNrOfcQIq1/1vnHu
	 7s5I9ePcMQTA/evyiRlGiX7eADyd299ctYzhOPzrC3Mc67QpcBgibSqT39Bb7NvtwAe2f
	 ssI0LcxrR235ooap0Uigqw3Yyw/alTUT9ugotIF5R6/Kk5OU0+qsfqEpLy+ZKrRs2OGQ6
	 7eTS2DpMPa5zDkNGka2qRabAOwOpYbdVtnvWzUjY8eB5VaGrKbAEFTHyEswOQRo+L3stz
	 ephxqS9XlrWZcNvFzzIlVAyNQjXIEaYpWTa1vGNQEdeuCHdouHL0YZG58YCtav+pnZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796740641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iMcEJxVV27u25t4jJnC7StpjoflIgYxKJGuR34PN3oQ=;
	b=gzVjv8MMl8G2wuL6wUti5z1rTH2X4yrKFPbUeQ3WUowANFFeyA+6uocPecTh5rPK/w5b
	 zOUBcCwYpXQhKoh0GI7OcfNOlRTyWt4ZKVX5aVB2auYUIhavKoesRABIofWnOBBIJvn9j
	 zTOl1MqxdXaqoal2bEOONEdnNhQEwjlmDs223PZ4NNE3e/noNI31GNtFPjh68i2QuPsfQ
	 imOHoX7/952wH8SSYU1uWJYW5bVqNO14qQ7TGJQq1/NyNrtbLLKVfc5tpbimppP4YxGDv
	 nvAGlX8/FFRxn365ti+hZscTvmdEGVZId65krnMcbAuKP3ocZSwmCUVmQdIzgTROiEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796740641;
	bh=iMcEJxVV27u25t4jJnC7StpjoflIgYxKJGuR34PN3oQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MgtDHegwpG9qIU/4gROVqTJbM2eOJY0xpEDkQkiLypeez88QoWfC/2ojgRHotDV3X
	 54uUbumt7JiktIk2v3KqRNIpSr/kpNI/Zue0w6wS2Mf5UtTdcTRCr1GEBQuMSohQdb
	 N2YzETAKA85FE7pZM0pfO7iARbnQQAGIU0bG70EscPt4P2zc53Xr66OXu7dcOJQI7U
	 db4Pd52b1nS43Zte9Xuw3+WxEsHyauJGaUPwq66EHo0uj/KgK7eewwz6HlfIq2B/RX
	 kuvMG3mD6n+9YbjSNH7YC2ZcCpyROEe1QB13GBvRCQOXUNoqrClGH0m/+v86020sSn
	 D2H4ATMhFMASQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3804A80F70;
	Tue,  8 Dec 2026 14:37:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C58931C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:37:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B767840665
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:37:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0Etj-PwYYyt for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 14:37:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E1D614065C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ze9Fk5Et
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E1D614065C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 14:37:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C964F43480;
 Tue,  8 Dec 2026 14:37:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090EB1F00A04;
 Tue,  8 Dec 2026 14:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796740637;
 bh=iMcEJxVV27u25t4jJnC7StpjoflIgYxKJGuR34PN3oQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Ze9Fk5EtEuGUi1EflZPGdOXs4Rqju1cFWDozzcDwNwsv69xmhIW2GLtxBM1lzUnv9
 eWY2bD70fssNTBQ2DAeIwUtmKEi3o33A3IFIYhPU/Av+QAibfiHDk2l3emIyWiipeF
 mdejJ5X+RX60N7XHg2XHpdEF/blxELX4W1diHNcOkNzdwBJsiZMg8xs7q+VRui7twa
 f3rg+gQzKPm1B6k51Pe9GeQJErWMn47hKHpIkep+lERZw6Lwf8ejUlF+IMtFAc8EV3
 3FAlOh5Tggc6VY/YgqWvNxKk8uNTgMP+jTav80po3WmhDxsymCvmkCL1YIq2tX3KhM
 HVOP24wOq3eXg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, Magnus Karlsson
 <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Andrii
 Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar
 Kartikeya Dwivedi <memxor@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org, =?utf-8?Q?Cl?=
 =?utf-8?Q?=C3=A9ment?= Lecigne <clecigne@google.com>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Michal Kubiak <michal.kubiak@intel.com>
Subject: Re: [PATCH net v5 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
 <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
Date: Tue, 08 Dec 2026 15:37:14 +0100
Message-ID: <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 07.12.26 11:35, Bj=C3=B6rn T=C3=B6pel wrote:
>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>> index 07231adfb5f8..052402766988 100644
>> --- a/include/net/xdp.h
>> +++ b/include/net/xdp.h
>> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned ch=
ar *hard_start,
>>=20=20
>>  /* Reserve memory area at end-of data area.
>>   *
>> - * This macro reserves tailroom in the XDP buffer by limiting the
>> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
>> - * is used for XDP_PASS, when constructing the SKB via build_skb().
>> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF data
>> + * access to data_hard_end.  Notice same area (and size) is used for
>> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
>> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve none.
>>   */
>> -#define xdp_data_hard_end(xdp)				\
>> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
>> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
>> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *x=
dp)
>> +{
>> +	u32 tailroom =3D SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>> +
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		tailroom =3D 0;
>> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
>> +}
>>=20=20
>>  static inline struct skb_shared_info *
>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>  {
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
> Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
> owner in __xdp_buff_add_frag() and check it here against xdp. To catch
> places that assume that sinfo is not shared. Does it make sense?

It does, and sounds useful -- the pool builds one packet at a time, so a
check like that would catch a user that keeps the shared info of an
older buffer, right? I'll look at it for net-next.

[...]

>> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
>> index 5ec092f7cb6f..28bdc63551bf 100644
>> --- a/net/xdp/xsk_buff_pool.c
>> +++ b/net/xdp/xsk_buff_pool.c
>> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>  		segs =3D 1;
>>  	}
>>=20=20
>> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
>> -	 * set yet at this point; we are before getting down to driver
>> -	 */
>> -	frame_size =3D __xsk_pool_get_rx_frame_size(pool) -
>> -		     xsk_pool_get_tailroom(mbuf);
>> -	frame_size =3D ALIGN_DOWN(frame_size, 128);
>> +	frame_size =3D xsk_pool_get_rx_frame_size(pool);
>>=20=20
> I like the cleanup. But is this appropriate for a fix?

Hmm! I can respin with only the move of the shared info, and keep the
tailroom of multi-buffer pools and the headroom limit as they are.
Giving the device the whole chunk, and this cleanup, would then go to
net-next once the fix is in.

Would you prefer that, or is it fine as is?

> Either way:
> Acked-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks!

Bj=C3=B6rn


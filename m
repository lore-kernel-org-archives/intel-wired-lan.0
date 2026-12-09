Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF587606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e6HN/hcd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glaGuaJx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6E03405AB;
	Wed,  9 Dec 2026 06:51:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rucTfA6J1edo; Wed,  9 Dec 2026 06:51:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29D0A405AD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799108;
	b=VWyuAwQtfzrHh3JZp4QRHeohg5I+7cQH/kVJ7iWWx4uP+W4Laf4fu/H+5rQ0tKBMMdta
	 bO8ClPt1B58KMp9AOr6JIAeNOoTnb6VmYxy520S9AiUC3vAPqJMOq+5bfeNhfAS1jrs76
	 wXmQEofvWfQuTVW1AVtRY2FHV4BvtPpW7yuwktP/h7BxYApjj260yS02TvwES4ZV3I9yd
	 ij+VOn/uCeMv4QTTRW8gV6s0UiLKW8mC0Monc+Jdmek8wkJxiv4eVdqXNP5tAbV35+NiV
	 elwhO5hyNa4/A06kw9d9YuoOeNQkTOivqqcKw2X36WUsaP33e+QgTH80OddtmYL99Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GZk0+N73vaE8AHqkItbJczuNa9eHlYwBDL9HLMruTIM=;
	b=l/oQHQSwqWnEOosTfSBdHjxY48fg2rtHtKpA823P74PCtv5rEoe2mpom3m5LaAMkVaCf
	 us9QlIoJKCEjRjbc2kxpFlGznYeYFcAefizrKvMOxdP8xJKvcq0Zd8MkViP1aDgzpzhm4
	 +Ws6H1ZA0A5q5ng9kRcO9LC6U15CWB0FIYrIHgEipuzhituS4b4KMRlFS8gTLsf4/IeDR
	 VJbH0n3gIQ1BSvpJGRIVs3FneoSdpCVP+dOqjHe3W6h7c7C2kZV3vOR8NJfIvi/MBMM96
	 qmgN8A+Hn9CIOLK2v2HU260e6o5v92pjQfMs6XuaA/d1Qbj5v3Aggw4J9i+0hOPe6Yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799108;
	bh=GZk0+N73vaE8AHqkItbJczuNa9eHlYwBDL9HLMruTIM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e6HN/hcdMb2mp06vFsst/IG8mEwNEhefVhtrvwyydr5uK0o5qOJx2ozI9Aa6LSSB9
	 awro2vjjKYllp+7st6+sUKedizr+hnBVaRRxI7XP65F9oUgdH9rw/pj7dft/K8Dqcx
	 vH49bFHeaKBsIaZexSCbuZh7XtiI+2FAE0eLRBIaoZ/7nvvH42a0qr05deOyQS5pGF
	 as4MXOkk15VSCsqNd2yIe8OvwmJqX+cM3FIj3S2EelKoUJ0Xnw6UAaaAxUbzq7EVhU
	 3mDgQ3jvJeiuhzZA21q2CwgW6vVn0IV2o4VJn2IJyQ4Pi5sTe2oaKCN82IvpYXEEwq
	 L6krOUAQXOr4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29D0A405AD;
	Wed,  9 Dec 2026 06:51:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6568D95F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4ACDB80CA3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jNm2Pam-IKgu for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:51:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 700DD80854
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=glaGuaJx
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 700DD80854
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:51:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4725B6013A;
 Wed,  9 Dec 2026 06:51:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AF41F0092B;
 Wed,  9 Dec 2026 06:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799104;
 bh=GZk0+N73vaE8AHqkItbJczuNa9eHlYwBDL9HLMruTIM=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=glaGuaJxXR+4+CEPmUieGyXrh6PWgNc7thFQDGdptE0Ix0jpUU2kk7tnDxi1LoZYm
 i0uFmSNu1qRUHTh8pSSGcVZuC7WY/Mg+jhc987mtf3yTha4oGjbYPP5E1XYXDpMBgl
 Cf/iTJjRp1KnGB7mhFxUBnM0LsfDhNS/bJpBZQHJ31yYAhZ+vZreABfJ9KNvCebpEn
 pBbkxH6g1YNm4OpXy7QKje/fGXke1j3+RuUr25FUogqFtD3lNZdzYCazk4ZsO7NaYj
 tOEIaIQr8HhWVYW3RCpR82bam1inDtC2HxlRrVYWdhCrflikiuZP7Ub1qd2pOyOwGS
 4vcYyLvrj3bfA==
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
In-Reply-To: <da1c003e-2db6-40ae-98d3-7524ed48e5a8@nvidia.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
 <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
 <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
 <da1c003e-2db6-40ae-98d3-7524ed48e5a8@nvidia.com>
Date: Wed, 09 Dec 2026 07:51:41 +0100
Message-ID: <87h5gnx7ya.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 08.12.26 15:37, Bj=C3=B6rn T=C3=B6pel wrote:
>> Dragos Tatulea <dtatulea@nvidia.com> writes:
>>=20
>>> On 07.12.26 11:35, Bj=C3=B6rn T=C3=B6pel wrote:
>>>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>>>> index 07231adfb5f8..052402766988 100644
>>>> --- a/include/net/xdp.h
>>>> +++ b/include/net/xdp.h
>>>> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned =
char *hard_start,
>>>>=20=20
>>>>  /* Reserve memory area at end-of data area.
>>>>   *
>>>> - * This macro reserves tailroom in the XDP buffer by limiting the
>>>> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
>>>> - * is used for XDP_PASS, when constructing the SKB via build_skb().
>>>> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF d=
ata
>>>> + * access to data_hard_end.  Notice same area (and size) is used for
>>>> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
>>>> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve no=
ne.
>>>>   */
>>>> -#define xdp_data_hard_end(xdp)				\
>>>> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
>>>> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
>>>> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff =
*xdp)
>>>> +{
>>>> +	u32 tailroom =3D SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>>>> +
>>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>>> +		tailroom =3D 0;
>>>> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
>>>> +}
>>>>=20=20
>>>>  static inline struct skb_shared_info *
>>>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>>>  {
>>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
>>> Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
>>> owner in __xdp_buff_add_frag() and check it here against xdp. To catch
>>> places that assume that sinfo is not shared. Does it make sense?
>>=20
>> It does, and sounds useful -- the pool builds one packet at a time, so a
>> check like that would catch a user that keeps the shared info of an
>> older buffer, right? I'll look at it for net-next.
>>=20
> Thanks!
>
>> [...]
>>=20
>>>> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
>>>> index 5ec092f7cb6f..28bdc63551bf 100644
>>>> --- a/net/xdp/xsk_buff_pool.c
>>>> +++ b/net/xdp/xsk_buff_pool.c
>>>> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>>>  		segs =3D 1;
>>>>  	}
>>>>=20=20
>>>> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
>>>> -	 * set yet at this point; we are before getting down to driver
>>>> -	 */
>>>> -	frame_size =3D __xsk_pool_get_rx_frame_size(pool) -
>>>> -		     xsk_pool_get_tailroom(mbuf);
>>>> -	frame_size =3D ALIGN_DOWN(frame_size, 128);
>>>> +	frame_size =3D xsk_pool_get_rx_frame_size(pool);
>>>>=20=20
>>> I like the cleanup. But is this appropriate for a fix?
>>=20
>> Hmm! I can respin with only the move of the shared info, and keep the
>> tailroom of multi-buffer pools and the headroom limit as they are.
>> Giving the device the whole chunk, and this cleanup, would then go to
>> net-next once the fix is in.
>>=20
>> Would you prefer that, or is it fine as is?
> I think it is better to keep the fix small.

I'll spin a v6!

pw-bot: cr


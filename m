Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4449F606A339
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 18:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=z87XTE5d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxGM6uOK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16D6160DF0;
	Wed,  2 Dec 2026 18:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iGlrmrVjtz_1; Wed,  2 Dec 2026 18:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C0C360E48
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796237686;
	b=C1czN0oHH0Lnl0JxvKc2r9LJmkPBwG6710/yT19fr57xv9/0WyAgEM8OE4p7trls1zVZ
	 E/SnN4yzj7n9wP26jPCxnBfPp/B/94qGibGLCZucWiXhmETWNIYiNmoH3sItHDJVAXMZm
	 NQ55Ya0tbo82jNEiSBc6Wrs9u4VnsMDMskaM1ClURlsn5WsdAP5LfyfT0bPNpp3MtFWVy
	 VXxZvOEaKD/oZ2Ft+6a+s/Lf9GvlvcnXoS7dozWLxJ7Idv/4mGnSNMnhGMQatRUqoHpQ5
	 mSGuQkphy81pIXQerORGu+e2m1sS1MVFbzcCGlRqcsQU72YGquWqxu+D9tJXirRSrew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796237686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iYkVNlUi3PA64/Y8a7T7V4vDWwuwWBKvFqoAMgQ1ZKs=;
	b=rbR2EwAOQK6SubqYzceUcVKLJWu9hVBD7o3BHWj1QFMjBaGfFx4FsFmRZtK+rpIE4UAe
	 D4rLgUSMV3F1JQ4mcV6NGD5ZnuvTXIT9xfnLMp257JQ3x2/rxfW8ulVWXAMWDqGDrDN00
	 cvPv49+Hnv2fCg+n+JI2tNuqPYHCzDMTMMATDgl03cSTTT+kvphKgBNQh1r1BoKy9AoqE
	 FB/B/bQrABs5u4qDhlld0igtvktppXTD+fGM5is2aMcwzSH9M7TZLo8DMrvG3uKJR5l7l
	 UddeJ2YixvPqQUw4icsvdhN+vsRpw7H/kGenpXVp01ocrQxO3JCBsxl0Ttjmmy8VWdA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxGM6uOK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796237686;
	bh=iYkVNlUi3PA64/Y8a7T7V4vDWwuwWBKvFqoAMgQ1ZKs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z87XTE5dNwLx+LzQyBgBK+PwXEJDDHL+xJG5VuwIonM0ujxPa+lGhxyLHCUHcljZx
	 7Zar5w4Efinib6EQUUbEaCBMpgH9e6cU7zzcUMJeoHi70FJED8dwFReL/cVe8NMeZV
	 oLdO/Czrty9f3rJGCTk/wN87ZhpPSrAcZ2xvhh4h2JJdPBmbuBUlxOrQBUc7bRcEnA
	 /cIpoN9WkFNOf5QXdzKLNKDV4CiqQTZtEu9RJ2VR9jv17ku3nS7yXMuQ8sOn7uD+wn
	 1J3nkVwwiyqng6XbDk+tGl6ZF92gSwXriee5Ok+i2Gq7qaPaivLe8sEk4LS4k/FzN9
	 5Q5sOWfOHyy/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C0C360E48;
	Wed,  2 Dec 2026 18:54:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FA252BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 18:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1178460EE5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 18:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WtX3QcmTGODo for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 18:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3560A60902
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jxGM6uOK
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3560A60902
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 18:54:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5A86B40A99;
 Wed,  2 Dec 2026 18:54:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B914C1F000C1;
 Wed,  2 Dec 2026 18:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796237683;
 bh=iYkVNlUi3PA64/Y8a7T7V4vDWwuwWBKvFqoAMgQ1ZKs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=jxGM6uOKa8F4CBKpUHalG0P917zMIzD0nuawbNIBDhaBz62kW9y1AM+avAIjaFZye
 oLcyryd24gPX9Rkeoqelekr3ybs/5RtsxJ+8pvJhh7wxvr2Fp2RcIGHLcrj6Ue9BDC
 qSN0MwAVlJUHVOaLOq5CC9gUMXgTGi7Dbrq871xx6V1Y7qeWzDf1XohE9OzxZQZxRS
 l69sDCMTrvdDbbXp98rtgTr41j76WIb/Fi8Xoa12FeII7/VVIly6LYwhH+UqiSlUY5
 nSVHNBsXi7mKrqvocNkKSt1U6j9/KgxOA823V+RzOUYJk5Pb3xcgupZDA6GlIrz+Bw
 Ymk6YtSRuke4A==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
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
Subject: Re: [PATCH net v2 0/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <axAoA02RawPI4rRb@boxer>
References: <20261130123737.125432-1-bjorn@kernel.org> <axAoA02RawPI4rRb@boxer>
Date: Wed, 02 Dec 2026 19:54:40 +0100
Message-ID: <87jylro6mn.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:

> On Mon, Nov 30, 2026 at 01:37:31PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> A packet that AF_XDP receives in zero-copy mode over several buffers
>> keeps its shared info, the fragment list and its count, in the UMEM,
>> which userspace can write while the kernel uses it. A rewritten list
>> or count makes the kernel read and write out of bounds.
>>=20
>> Patch 4 moves the shared info into the buffer pool and lets the device
>> write up to the end of each chunk. Patch 1 makes libeth count XSk
>> XDP_TX buffers one by one, as it read the shared info at a later bulk
>> flush. Patches 2 and 3 fix skb builders that relied on the old
>> tailroom: the generic one sized the skb head from the frame size, and
>> i40e, igb, igc and ixgbe read past the data.
>
> The pool size doubles, 320 -> 640 bytes on x86_64 (1088 with
> MAX_SKB_FRAGS=3D45), but fq is ____cacheline_aligned_in_smp, so the data
> path members keep their layout. Nit: sinfo lands under "Members only
> used in the control path first", though ZC multi-buffer Rx writes it
> for every packet.

Ok, I'll spin a v3, that moves it to the data path part of the pool!

>>=20
>> Sashiko found the shared info issue in its review of the AF_XDP device
>> buffer layout series [1], and the issues fixed by patches 2 and 3 in
>> its review of v1. Cl=C3=A9ment reported the issue of patch 2 earlier [2].
>> Patch 3 was reproduced on igb in QEMU; the others were not triggered
>> at runtime.
>>=20
>> I tested this on mlx5 hardware, and on igb, virtio-net and veth in
>> QEMU. None of them receives multi-buffer packets in zero copy or uses
>> the generic skb builder, so i40e, ice, idpf and gve are only
>> build-tested. Intel folks, could you run your multi-buffer zero-copy
>> tests on them?
>>=20
>> Also for Intel, found while auditing the drivers and not touched here:
>> ice no longer sizes its zero-copy RX buffers from the XSK pool. Commit
>> 3a4f419f7509 ("ice: drop page splitting and recycling") programmed a
>> fixed 3072 bytes, and 93f53db9f9dc ("ice: switch to Page Pool")
>> changed ice_setup_rx_ctx() to use ring->rx_buf_len, which only the
>> page pool path sets. An XSK ring gets the length of its last page pool
>> setup, 3456 bytes on 4K pages, or 0 if it never had one. With 2K
>> chunks the device can write past the chunk into the next one. I found
>> this by reading the code and did not test it.
>
> Thanks for the heads-up, I noticed it too when I ran v1. I'll send an
> ice fix.

TY!

>>=20
>> Changes in v2:
>> - Patch 1: fix the kernel-doc of struct libeth_sqe (Sashiko)
>> - New patch 2: size zero-copy skbs from the data, and copy the exact
>>   length (Sashiko, Cl=C3=A9ment)
>> - New patch 3: copy the exact length in i40e, igb, igc and ixgbe
>>   (Sashiko)
>> - Patch 4: set the flag on every buffer when the pool is created, and
>>   again in xp_alloc() and xsk_buff_set_size(), as virtio_net clears
>>   the flags of some buffers (Sashiko)
>
> Hmm, a bit of a bummer. Now that I think about it, could we piggyback
> on the rxq mem type being MEM_TYPE_XSK_BUFF_POOL instead? The core
> already relies on it in xdp_convert_buff_to_frame(), xdp_return_buff(),
> xsk_rcv() and bpf_xdp_adjust_tail(), so the flag juggling and
> rxq->ext_sinfo would go away. ice_xmit_xdp_ring() would first have to
> take the shared info from the frame, as the buffer it builds has no
> rxq. Or would this not carry over to your provider work?

It would not. The provider backs regular page pools with UMEM, so its
rxqs are MEM_TYPE_PAGE_POOL like any other page pool queue, and it needs
the flag and ext_sinfo anyway. With the mem type, net would get one
scheme and net-next would add the other.

It would also add a load through xdp->rxq to
xdp_get_shared_info_from_buff() for every driver, and buffers without an
rxq, like the one ice_xmit_xdp_ring() builds, would need driver changes
in a net fix.

The flag stays inside the pool code, which sets it again whenever it
hands out a buffer, so drivers need no change. I'd like to keep it.

pw-bot: cr


Bj=C3=B6rn

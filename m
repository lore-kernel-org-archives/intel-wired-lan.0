Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610ED606A689
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 07:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5syouTi2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca3zWkLz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EFBE40B2F;
	Thu, 10 Dec 2026 07:39:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nFsCK3ZY--T9; Thu, 10 Dec 2026 07:39:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8FBDE40B6E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796888373;
	b=cC2ehLDUsb08tMm+hEZtxaKjzJ3myKxhNailgOCg5TTu7TQlYtaeoUS0P2yBf5iENeuQ
	 hnGcXdLFcRMDxBpVl+lHx7LtycPu+31W8iY56C/6kIhXwCB6ll/kXQPtlJLN4o4kTXUn9
	 Q2Ho9Mi9wgDnsoWJpHE69z783406cdetw1voSrXHMpjWXIPad0b2R1Y1C8rBbmrW5rbhY
	 8XU0mpmC6oQbQAjiGteRT79GAtJ2lolXmWF5nB3gwNyWPmKXBCG6zrVIYmmvbFdwIfXQC
	 0Osls41np0xK/C9tEXGtvi1+18TNHFMNW3zUv6TElFtwSX9Q5oQRMuVBaU2c3oJHOfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lPUabu5zGTFdxiEjEFOe54osGaaN29fURCUJMctLbVs=;
	b=iHNUC/yz9ynzJNt1uLAi55/pNWmIU68EOqHgWPbCG+jZrC1KABVPmStalkmF9tunOhYR
	 oIUY7j04rb4eye5PEMU9vrl4ySlcy+/5JPSQP1xExnCiPj4e+02fpVwTCqdFshfzaVGd0
	 pzqK7zBGlgGL1djK0lmrBcTehfANwfAFccUwHDQM+Bk7HYhQTIjYV4laf7TS2PAGyhPyt
	 rcksFDqg0xa/YFdTTVUap/6jPzevhz51i341ZVmQSRRovyhjB4+7x5g1awufT1mXe9tKT
	 VYbHcJP2ihkgnWDeymIOq2Q0Oh2pDYqA9beM62fLuPHIBhgZI+FMDJR6kVvedDh309A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796888373;
	bh=lPUabu5zGTFdxiEjEFOe54osGaaN29fURCUJMctLbVs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5syouTi2xTdb3jZ8fs5ZmJEO+Sf7M4tnmdUUtnWi/Si/ecisuOw6ohGQhkbglM+dG
	 lHyFKUnB0sFv0OLExX0JAYHwFT2zPNQBK5dluSwpZ6PmfGumXlSlcYDvI4+xg4CF4X
	 poqkoiUY/oBg/LhzKek8qkpEzphB+GomhOO22vwOxLiktGU6wjYVkPEho1kpO9UiKi
	 yFvMHa951MLcZEoPbZWMHwQ6KTOHVLYFMaS+yTnQ4yAJs4+9VbtEDJkA2OurmWByMQ
	 hlY0B40oG5W2DBZ/ZVBv4xbHCGBZSms2JMol/PKpl2eSeAyTyPMt+F6h+i0CyeSkil
	 Nro6LwFLSEcrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8FBDE40B6E;
	Thu, 10 Dec 2026 07:39:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD84B76E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:39:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B350A40607
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F2bpjVZTLidw for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 07:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E3A3D40384
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ca3zWkLz
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3A3D40384
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:39:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE51B40600;
 Thu, 10 Dec 2026 07:39:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D801F0092B;
 Thu, 10 Dec 2026 07:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796888370;
 bh=lPUabu5zGTFdxiEjEFOe54osGaaN29fURCUJMctLbVs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=ca3zWkLz12GReFBz/Djmwylp+dW4NphvNDSNrHBX80wwyrUnigDdky5h55IvgtH8K
 4El4fHMY/NUqBnA/is4NhAZIb3pLgE8dJK6Me7t5Sn6sVU60fvE5Q85S+rzmPY0MOE
 LUeWQlRCa1qaYQ3Vo0B9p/XX7m5ICuraYCFjGV+Qw9nTHkCnr+qxxxx59YkyQRPge6
 MG7wV/x4qsTGeKxPDE+hJNuCPpjBvZ5TqLUQKgMdTvD/tZHQAuTsbni7efb6HFqNqU
 PSuSloL+Q+5ebwLpLrBs2WwFuSOOAkrVNHuXwcTrCcPC2Wteo3ZnL983Q7CbFiGE2K
 Yn5tYq88GnoDw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 michal.kubiak@intel.com, dtatulea@nvidia.com
Subject: Re: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179685541005.3148.1714060539827476595@kernel.org>
References: <20261209065904.1420738-5-bjorn@kernel.org>
 <179685541005.3148.1714060539827476595@kernel.org>
Date: Thu, 10 Dec 2026 08:39:27 +0100
Message-ID: <87a4mdwpn4.fsf@all.your.base.are.belong.to.us>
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

Another day, another broken path!=20

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] This patch makes every XSk buffer resolve
>   xdp_get_shared_info_from_buff() to one skb_shared_info per pool=E2=80=A6
>
> --
>
> xsk: Keep the shared info of zero-copy buffers in kernel memory
>
> The skb_shared_info of zero-copy XSk buffers used to live in the UMEM
> tailroom, which userspace can write. This commit moves it into a single
> sinfo embedded in the xsk_buff_pool. Every XSk buffer now carries a new
> XDP_FLAGS_SINFO_EXT flag, and for those buffers
> xdp_get_shared_info_from_buff() returns rxq->ext_sinfo.
>
>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>> index 07231adfb5f82..d0269a995b16e 100644
>> --- a/include/net/xdp.h
>> +++ b/include/net/xdp.h
>
> [ ... ]
>
>> @@ -81,6 +85,12 @@ enum xdp_buff_flags {
>>  	 * XDP program is not attached.
>>  	 */
>>  	XDP_FLAGS_FRAGS_UNREADABLE	=3D BIT(2),
>> +	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
>> +	 * the frame, as userspace may write the frame. The pool builds one
>> +	 * such buffer at a time, so a consumer that uses the shared info
>> +	 * later must copy what it needs.
>> +	 */
>> +	XDP_FLAGS_SINFO_EXT		=3D BIT(3),
>>  };
>>=20=20
>>  struct xdp_buff {
>> @@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char=
 *hard_start,
>>  static inline struct skb_shared_info *
>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>  {
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
>> +
>>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>>  }
>
> [Severity: Medium]
> Does the "one multi-buffer packet at a time" premise hold for libeth XSk
> XDP_TX? In one path a head buffer seems to keep XDP_FLAGS_HAS_FRAGS after
> its packet is done. It is then freed later, while the pool is building a
> different packet.

Thanks. There are two issues here. The old libeth handoff bug belongs in
a separate net fix. I will not address that in this series.

What 4/4 needs to address is the new write to another packet's fragment
count.

Packet A arrives on a zero-copy RX queue and the XDP program returns
XDP_TX. If libeth fails partway through handing A's buffers to TX, A's
head can keep HAS_FRAGS. By the time TX frees A, RX may already be
building packet B in the same pool:

    RX builds B: 1000-byte head, one 500-byte fragment

    TX frees A:
        if A.HAS_FRAGS:
            free(pool.rx_frag_list)  # Old bug: this can be B's list
            sinfo(A).nr_frags =3D 0    # With 4/4, this clears B's count!
            clear A.HAS_FRAGS

The fragment list was already per pool before v6, so libeth could free
the wrong list without this series.

The count is different! Before v6, the reset only touched A's own
metadata. With 4/4, B can end up with zero fragments but 500 fragment
bytes. On XDP_PASS, the skb can then report 1500 bytes with only the
1000-byte head attached.

Delete the nr_frags reset in 4/4 and keep clearing HAS_FRAGS. Readers
don't use the count once the flag is clear, and the first fragment
initializes it again. That removes the new write and lets the two fixes
land independently.

I will do a v7 where the only change is the clearing of nr_frags.


Bj=C3=B6rn


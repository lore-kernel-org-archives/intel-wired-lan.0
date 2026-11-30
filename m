Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F25606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 12:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8O7E0eA+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnegZSG5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE39A80981;
	Mon, 30 Nov 2026 12:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id umWr7K44It6W; Mon, 30 Nov 2026 12:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4079580C45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040356;
	b=ERoRz8B6GzqX04cM6jSzDwhZmdIGq6CeJ3bg+lhLgmjQmWRKMKlXKjFiKH0tmGI67Jks
	 MPu1Hwbho5gfEIHFNU0duNmXFRjc936XNvrd5qAyqWh3I1dB/yH+Dg1MqlxHuHqDrljMV
	 JdDleIzerGlRhomlPF3bj+xb8ZTjKJKRlv0C4SJF42a0sJZNl4xOK+75z7X1D7THVKZY8
	 r0T6CzcfatMCxsNaETIwK4Q2px088qSR/Lpt3W2flfVmfjSgqtedvcqM4zKvleTBpOIoM
	 kaROr8iZp3ygTsY+FTI/A/A8n4XgW55unz9ZcKSGZX/iSiwxGyOmjHUxMuCKMhKKrnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040356;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Vmpj+dgt3SgVJ3+YtA1/zdKW3wNLlkWR2+/6TT50Lig=;
	b=kjMwmdF3NkpnW88uQPYWorf9MtmAVZtMo6XmkT35a34FygcaQOR5xaoTMRpcIqTwOwFS
	 fWjG6/A7xMt47PhVjODDLGLGAqIMJpEN/6XUwngMEkLGJZxGJG3/0x0pWq9mWnzQ7ZnHN
	 Ftd05Ob/66pZVdvDJLDEwSQEgB/dpOH8M3FVmACXLWPkTEtytCW8VdI6+Q1dNJG1HHIoR
	 WKwBfeItiLFKKoVWDzU+7/AHQiKux49JrBZ0lj0MjL0RlFIxQaRA1kK7IXApp0aA7L44r
	 tS6IqUKsZ6kpYF6SyLICM95JgD6+fqCNHC+x42S/yHU8dYQDWU3yUbMQDZYCccfqSnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796040356;
	bh=Vmpj+dgt3SgVJ3+YtA1/zdKW3wNLlkWR2+/6TT50Lig=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8O7E0eA+9k4yzJ2zZ1sJ6aqQGU1AiLE5umO2LEh/OAj1Va0pQpNHZ0lLFMz17cpXg
	 uZ5WHYZfHkaFQDjO1qQgOAv5cc7ULotSFyBr7c1cY7RV2weeH6dmR8tmJjD1d60CEs
	 756F2gYMRo74e6lRyEZL7JabSCLS+pZpOw7LMRPh6t2eEsffSUf6ugPJT6ie3IpTMe
	 m0lfijKAN/JxDwUXFim148041aMxA1SKhivFpIq1TKYCQayOzB9eD/kVCDf07Nbvl9
	 s6SD8JIGQjtVkBkaa5R6RgNa1nCObIshImX5NNMnu4WcBFjbLd79zKKAat2UAG9sR/
	 Y0IEBW7gOuCdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4079580C45;
	Mon, 30 Nov 2026 12:05:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D9509712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:05:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF21E4008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:05:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XkhtDuIyIYIN for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 12:05:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 123B340064
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hnegZSG5
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 123B340064
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 12:05:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D87E5402DC;
 Mon, 30 Nov 2026 12:05:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C2D1F00934;
 Mon, 30 Nov 2026 12:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796040352;
 bh=Vmpj+dgt3SgVJ3+YtA1/zdKW3wNLlkWR2+/6TT50Lig=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=hnegZSG5Tv5y8BMQ3Sv6j9Cx2x2v8QUXqQ6qMggaX6QVA9f4t/3ujnjznKi1PZzKq
 f+PCOc/Fv6n0FLhI8O59qPlfsplRaih78xu4eg+z8JanwGMDEjF6jVQdsZ5jUtFVdU
 u70Xx3C6+KInd2Ls0PmAMUGXmPws+jL4J3jJL/ZJztx1qWUF3BkzmPnwhiTPhlDbC+
 9wqaz1Lz9bBPzhqDFCoeZF7Ryx64iDhJPNXbDzWilLUymMOHwxWsZbZ5C22ZvVjrhC
 ymM9hPEDrftiOUgXSlsiHGpLXbisYpnP7/G64QvNw1Qc+wKfO7Mkb1A/rgVgRBrAV/
 CH6nr+JESgHMw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Simon
 Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin
 KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Tony
 Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Larysa Zaremba <larysa.zaremba@intel.com>,
 Tushar Vyavahare <tushar.vyavahare@intel.com>, Jason Xing
 <kerneljasonxing@gmail.com>, Bastien Curutchet
 <bastien.curutchet@bootlin.com>, Colin Ian King <colin.i.king@gmail.com>,
 intel-wired-lan@lists.osuosl.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/3] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
In-Reply-To: <awnZgwW2z3fDj1Jx@boxer>
References: <20261127142131.3527737-1-bjorn@kernel.org>
 <20261127142131.3527737-3-bjorn@kernel.org> <awnZgwW2z3fDj1Jx@boxer>
Date: Mon, 30 Nov 2026 13:05:49 +0100
Message-ID: <87y0aazfqa.fsf@all.your.base.are.belong.to.us>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:

> On Fri, Nov 27, 2026 at 03:21:28PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> A packet that a driver receives in zero-copy mode over several buffers
>> keeps its shared info, the fragment list and its count, in the
>> tailroom of the UMEM chunk of its head. Userspace may write the UMEM
>> at any time, also while the kernel walks the fragments, and a
>> rewritten list or count makes the kernel read and write out of bounds.
>>=20
>> Keep the shared info in the buffer pool, which outlives its buffers
>> and the queues that point to it, and let the device write up to the
>> end of the chunk. One shared info per pool is enough, as a pool builds
>> one multi-buffer packet at a time. libeth read it later, at an XDP_TX
>> bulk flush, which the previous patch fixes.
>>=20
>> Multi-buffer pools now give the device the whole chunk, as
>> single-buffer pools already do, and allow a larger UMEM headroom.
>> bpf_xdp_adjust_tail() can grow a packet up to the end of its chunk.
>> Copy mode does not change.
>>=20
>> Found by an AI code review agent, in its review of another series.
>>=20
>> Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
>> Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>
> I applied this change on top of my changes implementing xsk.py in drv-net
> selftests and gave this a run, plus a patch 3/3 was adjusted to fit the
> new python runner but intent stayed the same.
>
> Test used Intel's e810 (ice) back-to-back connection, 84 cases passed 0
> failed.
>
> Tested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

Thanks a lot! Sashiko found a few real issues, so v2 changes this
patch...


Bj=C3=B6rn

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04440606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 14:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2XnVyCzN;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glCw43/r
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9F08406E2;
	Fri,  1 Jan 2027 14:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7drg0ih2NUEg; Fri,  1 Jan 2027 14:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 19892405D9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812836;
	b=c5vJGdOXn3INOKuFM8ihLSe4SXaazaIAsdPSFFbvWypkQqimEujGpdc+0McZGn3PMJ4a
	 ah6wDprANCGZhb8tNVdbp6whUJGgWY34T9JtcLBaG7iv0eCePPfPUCzscQXovCoN7FvqR
	 95p5lfvYDWK2lORZ6jFJMFI5ZceYgJePUw5f6kV7QO15mka2wurXvR51zyhBB8W25wfFb
	 31zVXX+vbRPVdkgqP30QhdGRpG8OAuHW3IGor4yvKZ+4e6xbwMOWwZQgsBMdzWlkv1vo+
	 5ENVbRGuB8OQrb9eFmnoIIVYj3ujEPtNI3/pTFRCgL2Ns4X0SQtC35xqul5aWifw4vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=o84Gxb85bfdzNark8+0feNgySJHF6Hlp2nFNB1j1VSQ=;
	b=G9lj8jJPN5qdSAtNxLdSYZo3X/O/osXPXIb7i8KO2J6tqhNFq8MbDsZdnftfgo92OjYE
	 bu2WG9hLLHLk5EDcewlN0ecr7+3lN2aColUN9cusuF+xe5oa70fP3e3gtutSdXXdHzCNr
	 6VshP2ElfG7s0cB4DY1LKT3NltgB3vNH7su2ganFa1hm9ZI+Nc/wrXPgqAfWYT0xGiFc6
	 Vfat1xaXXS+AOptRc8vhTXNklrK3UMa1MMEIim8VAgfNce0t0R8Zpx4XZm99eRXF4zcfu
	 64TE5pqzwWYi2Xk93WA+vu2gep+wOJK/MuKZHZLhdijZhLDq9oeVw4XBydK8olUeBaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798812836;
	bh=o84Gxb85bfdzNark8+0feNgySJHF6Hlp2nFNB1j1VSQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=2XnVyCzNDvjPfKhJdkwC+0VA9Ba/AJ6jC0uzVp5e9KxVaIXaaut35nQ7DYdn1BYbR
	 otSbJGMpwETGdh3gMtGDC9pRLCPaKL+WuiZLxf6V8+d2Yg/Y7hvDHFUz/EZqcofDFD
	 23uxP5xTCKQYFmwI+CDGj+cTaJXuCsqrk2I2YhB1RT3BswYnBJEkqthk+HMJmO2U7/
	 BpcrjpqFvqvkPOUjJcJYgAcX38PXG+r85f7Yu+n2CJlYfJaPTSbrcZYeIgNLz7vprv
	 rplH8fF2oUpOzoa35VPOJSrlDH8dHvWc4clTDoJX3H/99W7B1KCG72MV0o6axCammF
	 lrSrR5jyoDtEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19892405D9;
	Fri,  1 Jan 2027 14:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C3D3BD7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B587380BFE
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jf7TSNg5FSz4 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 14:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D3D6980BEC
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=glCw43/r
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D3D6980BEC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 14:13:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D859F43D0F;
 Fri,  1 Jan 2027 14:13:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80581F000C4;
 Fri,  1 Jan 2027 14:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798812831;
 bh=o84Gxb85bfdzNark8+0feNgySJHF6Hlp2nFNB1j1VSQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=glCw43/r2Nytn3MECvB5CmMIJJmpcXBu32zg8CDrxRv+XcXFA9gdIxS+EvWS6GpBH
 McNbOZofJrtDzTl/DhUAxAlMj1mIlBb2SHEt8Gpyr5gUKvoCz4V9WjAiJK2PyOVS+A
 wtji5PH4vMpXHKkKkUrtguecSevhcp1Xdil37pNt2yLjoanAnedtMsB3QXYx4N9Gpe
 ixFM70+842ECNXkgJqAADgHVqvpfPxJWQVpNf3tVlc/tpNoml7sCbJLh2c99eQY/FJ
 stsodRWjifBE1RNdeSFgDEuU2w6Ofp4aBCEk9W8nF3uyfgqijuV5RbOGBNGovniBt3
 fKygq1TbJRPUQ==
Message-ID: <sashiko-outbox-294758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 1/3] i40e: validate the whole ADq request
 before changing VF state
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261231141228.366722-3-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
 <20261231141228.366722-3-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 14:13:51 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i40e: Fixes trailer cites c27eac48160d instead of 0c483bd4b826
--

commit b8bc6f51467e2ed7b618bd83ce6f60df75660eb4
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

> i40e: validate the whole ADq request before changing VF state
>
> i40e_vc_add_qch_msg() updates vf->num_queue_pairs, vf->num_tc and
> vf->ch[] while it is still validating the request. If the link speed is
> unknown or a rate is too high, it returns an error but keeps the new
> values. When ADq is already enabled, the added channels have no VSI and
> vsi_idx is 0, so later requests for them operate on the main VSI of the
> PF. An untrusted VF can use this with VIRTCHNL_OP_ENABLE_QUEUES.
>
> Finish all checks before storing anything.
>
> Found by Sashiko. Compile tested only.
>
> Fixes: c27eac48160d ("i40e: Enable ADq and create queue channel/s on VF")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

[Severity: Low]
Should the Fixes tag point to 0c483bd4b826 ("i40e: Service request to
configure bandwidth for ADq on a VF") instead of c27eac48160d ("i40e:
Enable ADq and create queue channel/s on VF")?

In c27eac48160d ("i40e: Enable ADq and create queue channel/s on VF"),
i40e_vc_add_qch_msg() finished all checks before updating
vf->num_queue_pairs, vf->num_tc, and vf->ch[].  Both error returns after
those writes (the unknown link speed check and the max_tx_rate check) were
added by 0c483bd4b826 ("i40e: Service request to configure bandwidth for
ADq on a VF"):

  Fixes: 0c483bd4b826 ("i40e: Service request to configure bandwidth for AD=
q on a VF")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231141228.3667=
22-2-omermetekaya0@gmail.com?part=3D1

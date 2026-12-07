Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868FB606A697
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 20:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X1++EA0s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ejsq/3cV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6AA9E80C38;
	Mon,  7 Dec 2026 20:40:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IU93rbBhW6zS; Mon,  7 Dec 2026 20:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B19280C45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796676034;
	b=eQU2ING1v2Su35c+pRPdrABtM0QrP3+dmmlj12QhsePBX1NS3HeMZJ/26ncNYUzoZgU6
	 SDv4pHVbTustnTKOxCJpzxfsNT5rVNKys8BjB+2sECXiW5NII6xlvtaLcfv0qHYsLS7c4
	 jMYM7Uqz+x62kf6wui1SSKiKhSjl40qVcjngZ/GYfImDRKcsqlDYCaonqg0eOB6wclDhj
	 FAmxIZYKpYdYtWqHvvq/OS7c7nmJJc5IuycR9RKzNblGVvearp9hmzyThxEOd+8cZqu2i
	 oqXtdUcFUrEsBSPlsmt+XBGJD2hLp5Ug8gcG7f8JRHxSuMNpejKlVBPGMkilhbXAt4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796676034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=xwySBOOkfe7p0Ah9ddnFURoIdUPwEGwkiKDbA4sQI2Q=;
	b=a1g2UeAbSrfVqeKvSMwXEXOmwV5qYtHpGlY0YGXx6hmKpwhC17u7Efs8I8v8fP0ZhQyv
	 D4rOile26cYZshzwgG3TwMpHHpZIfsv/9afwBPsUwPg6QJ51ANFQCEOChZ1H6M1fZmhSQ
	 8uLt6+QSX1F8Ksw1lgyokzFoRLhZ3yR7el9MA5mzUt0w0y2PuJPLGVITm3uCf4HipM4oL
	 JyFVj0p44y2SXCBjo1VrQoEFNT4YayKs59aZHezryNNAkAwplJKur+fVoJQU1RVRboQBO
	 Xf4nY64XBGh42sSe5ggtJe7HSSDso6QCYHrFyEXsx8s2im2wU54d/vDN3D9/GELQukQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796676034;
	bh=xwySBOOkfe7p0Ah9ddnFURoIdUPwEGwkiKDbA4sQI2Q=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=X1++EA0sFcz5PULdm5+fOWQsv3RasT9DGLIAkSyWVeyqgAhMStWbUvlmcb7C1XaN9
	 F+J8ccfZlijqpprtrq6WJclYk4DOH0KeK3srwQ/bcg+BzwVceKCILG78wKIJJNicY/
	 bUgOgdYBCUTEa75+t1O8g3jjULgRiZ73xD1v87ueeE92umtG1uTz3N+eHtWj8poXVV
	 8BSPjL8oYiCeWuCP7eS0onBtUf7BzbeDKWjaCtIb2yKwdry3YSRMNrMOailyzUbThA
	 9g22+EvOgQZILNe0GXsgWrg8jDD/f/iBlbIGXIIdx5Iw09se7gnFCaZi640K9upIME
	 SR42fAVpodBGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B19280C45;
	Mon,  7 Dec 2026 20:40:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 93EE12FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:40:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A53C400F1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E05Mv78BusLS for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 20:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9A58B40082
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ejsq/3cV
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9A58B40082
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 20:40:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BE4476244A;
 Mon,  7 Dec 2026 20:40:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649671F0093B;
 Mon,  7 Dec 2026 20:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796676029;
 bh=xwySBOOkfe7p0Ah9ddnFURoIdUPwEGwkiKDbA4sQI2Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ejsq/3cVatszx3GPTQOCvq8i210jeJ7PyNFZJPOKWcTEyDYKtTPHSpJI8708fjfim
 1nW2qbxVH5zGZEWNtpLQN928GWtk8DOnSBTNRr0YMqWyP2f5oEH7kGZD7+mzlhU+eH
 PUwWX4FbRoaQVmKn1VU0JLmgeZcEV4djlEqFMqzihvSdNkEn1OeQDwquziZj+nASXv
 unOi9dBBP0kTIX6k0A8MJCGZNHpr3EEaTTN3+WEd+0sgs4p+KZ1OEF6m1aSAngIfEI
 Pz+IDCsbqz9XXuH9jiypQ9O7JdeALpzyBxqxks8kXftYXL58iaK0ima4C7JA/RPDjr
 9eCpsfd0y/pdQ==
Message-ID: <sashiko-outbox-255048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [[PATCH iwl-net 1/2] idpf: bump req minimum vectors and fail
 gracefully if not available
To: "Joshua Hay" <joshua.a.hay@intel.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261207194411.262917-2-joshua.a.hay@intel.com>
References: <20261207194411.262917-1-joshua.a.hay@intel.com>
 <20261207194411.262917-2-joshua.a.hay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:40:29 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] idpf: u16 underflow in idpf_intr_req() causes vector_stack OOB
  reads
--

commit 127d54b59f0de789e68db423f80d75666ca67451
Author: Joshua Hay <joshua.a.hay@intel.com>

idpf: bump req minimum vectors and fail gracefully if not available

This patch raises IDPF_MIN_Q_VEC from 1 to 2 to account for the reserved
NOIRQ vector and propagates vector allocation failures in vport init and
soft reset paths.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/et=
hernet/intel/idpf/idpf_txrx.h
> index fe0c913f9bb95..ac243a62d8d84 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> @@ -58,7 +58,7 @@
> =20
>  /* Default vector sharing */
>  #define IDPF_MBX_Q_VEC		1
> -#define IDPF_MIN_Q_VEC		1
> +#define IDPF_MIN_Q_VEC		2
>  #define IDPF_MIN_RDMA_VEC	2
>  /* Data vector for NOIRQ queues */
>  #define IDPF_RESERVED_VECS			1

[Severity: High]
Can raising IDPF_MIN_Q_VEC to 2 underflow adapter->num_avail_msix in
idpf_intr_req() and cause out-of-bounds reads of stack->vec_idx[]?

In idpf_intr_req(), pci_alloc_irq_vectors() only requires
min_lan_vecs + min_rdma_vecs, and the RDMA fallback only triggers when
actual_vecs < total_vecs:

drivers/net/ethernet/intel/idpf/idpf_lib.c:idpf_intr_req() {
	...
	if (idpf_is_rdma_cap_ena(adapter)) {
		if (actual_vecs < total_vecs) {
			...
			num_rdma_vecs =3D IDPF_MIN_RDMA_VEC;
		}
		...
	}

	num_lan_vecs =3D actual_vecs - num_rdma_vecs;
	...
	adapter->num_avail_msix =3D num_lan_vecs - min_lan_vecs;
}

With default_vports =3D 1, total_vecs =3D 6, and num_rdma_vecs =3D 4 (valid=
 when
IDPF_MIN_Q_VEC was 1), min_lan_vecs becomes 3 and min_vectors becomes 5.
pci_alloc_irq_vectors() returns actual_vecs =3D=3D total_vecs, skipping the
fallback and leaving num_lan_vecs =3D 2 < min_lan_vecs.

The u16 subtraction underflows adapter->num_avail_msix, so
idpf_init_vector_stack() sets stack->base and stack->top past stack->size.
idpf_req_rel_vector_indexes() and idpf_vector_lifo_pop() (which checks
stack->top =3D=3D stack->size) then read stack->vec_idx[] out of bounds.

Should idpf_intr_req() also fall back to IDPF_MIN_RDMA_VEC whenever
actual_vecs - num_rdma_vecs < min_lan_vecs, and should
idpf_vector_lifo_pop() check stack->top >=3D stack->size?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207194411.2629=
17-1-joshua.a.hay@intel.com?part=3D1

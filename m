Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5747D606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dKkDZnTp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Csa/sTqk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A9CF40CC6;
	Sat, 19 Dec 2026 00:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXY86FgOIdRA; Sat, 19 Dec 2026 00:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 463A541116
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797640423;
	b=jYB/H0imxtOxEIPSkEc+pfTNXGQZY9+pcbZI9QJvrDM+T2IJhPQEDKnXTqF5+q7uNdL4
	 Fceq4wBnjpNIhxlYvYE4AXGsXQsIUlfNZaMIR2YKhlU0XPUuVjidxN6zIulW4lat315Ah
	 jky8FfH4bDQrfsA1oZpiPex8X78yzF5EdcMcNMuhPHITDHj/8yAvJ+S1fUz8J6X9J1ApH
	 aiAsEhdDlbPm12bghXTk4ADqoUtzjEjdJDD++r4LuiTWVvP/Ot8i8H7w1kBr6aG4uA0k+
	 ubprpMNXuxFjdoEh4aJHdwIU0qQuztWnCJ+zzLqaDiA7dL5uSUrSkp8IWXrvYWLwAiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797640423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=U935MwTLs2SHz3Ylh/EYm+W0hG6cBiQPUp8XFzXrZwM=;
	b=OYDcLrQPZphW3t8Hv7qBKc3zTecE8XQlit8XTgXaKbfT4I3/2cbWEPIDPR09t9t0ECXX
	 9G/R6B/YwSpDm33QyfqVqMkMQFN+Ab9TJyKh6sHnPtKx5VgYpV7QIsk9rq613fvq4QJUh
	 CuAR4OH38H6m5VFweLbBYWWuEbgAqUu+1iVWjPXEswfOlnwTLVQIpVadihvvv6PGRCxNm
	 uSmLJrsfqkIZcRK3JSPHBdM7Ac+FQR7rRkV4ZpBQnFZvHswwx6rmZbzzizJ3buVzalkC3
	 fDWJk5bBZKCd9NgwWzaHYOqt/lLRLjmuaMH5dU0CUm4aS3BxPoA2RrCtw7gYFHJSpuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797640423;
	bh=U935MwTLs2SHz3Ylh/EYm+W0hG6cBiQPUp8XFzXrZwM=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dKkDZnTpDnUULFFc8KlB3nMiOot3PLvtk+LiJ3keVwUIcMq88v0GPt2x4yiOvdCcF
	 eEmkZvlUwqIbkm+qZ8tbCwolHrpXCX5t1Eat/IFcSLDX9nBI9GgeAX6T5bcHyHgqdG
	 WuFmmH5cuoFj5nksgcczvvSIZVd2fR2EqJG4rMR4WamMN16MWIkWkRX4UsyF+JoGqY
	 KMVOp6gc5Y1DgRkyFS+DIlHICHXmiiUxk0SgMcc/uRMvvEp/ON8Q2CTKnbjMIXUFff
	 AYvs/3UNzMW/TqTcyim+CC5I0xEM24mWlDkFC6V4tn1Jfzo2DJrWxxAEoCLVHoi0KO
	 u+wS1I6m8BFGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 463A541116;
	Sat, 19 Dec 2026 00:33:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 475E99DF
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:33:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2DC016100E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:33:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l9tBJhGcWsOF for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:33:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C0FB606F1
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Csa/sTqk
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3C0FB606F1
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:33:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8ADFF60D15;
 Sat, 19 Dec 2026 00:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FDCF1F000D9;
 Sat, 19 Dec 2026 00:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797640416;
 bh=U935MwTLs2SHz3Ylh/EYm+W0hG6cBiQPUp8XFzXrZwM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Csa/sTqkwD8wzl0CTS1d13wMTj3fsMbINsZ6fVIoAdpDFyWlHuHhtpgrgXja34NtC
 4od6A8JkcCKF83OtpcmGpnmcU2m3mQduZeC8E7mlYU//4I5Wb8sACWMXq/Z01jUJf3
 yDBPGzvAkDIzXL5Puch5d6x+tBA6bfWMANSgVvRh3IQ+bOrvRfdMV+QZE/9qrGMNzn
 hGThlwpPVbf9Y2FVAML0kp5dpOXIHty6OO6mZwMVsgFbzGqxvEJ0QsaLb7bDGXT8ko
 lM9Z94NEE4M7ngCfFMeIQwsWE/yedJJXFkCrusDCs/MiE5nZBvzH7lxnRK7H0cOp0v
 JyHt29Qj5eTrA==
Message-ID: <sashiko-outbox-278858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
To: "Konstantin Ilichev" <konstantin.ilichev@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261219002359.3255522-6-konstantin.ilichev@intel.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-6-konstantin.ilichev@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:33:35 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: missing READ_ONCE() on little-endian path in
  idpf_xdp_parse_cqe()
--

commit 9b5e244e00af465f6534566eb513925cbf05f7a2
Author: Konstantin Ilichev <konstantin.ilichev@intel.com>

idpf: read XDP Tx completion descriptor as one word on big-endian

This commit changes the big-endian path in idpf_xdp_parse_cqe() to read the
4-byte XDP Tx completion descriptor with READ_ONCE() and le32_to_cpu()
instead of two separate 16-bit accesses.

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet=
/intel/idpf/xdp.c
> index bd342de35c2e6..c6e147b38a701 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
> @@ -236,8 +236,7 @@ static int idpf_xdp_parse_cqe(const struct idpf_split=
q_4b_tx_compl_desc *desc,
>  #ifdef __LIBETH_WORD_ACCESS
>  	val =3D *(const u32 *)desc;
>  #else
> -	val =3D ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
> -	      le16_to_cpu(desc->qid_comptype_gen);
> +	val =3D le32_to_cpu(READ_ONCE(*(const __le32 *)desc));
>  #endif
>  	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) !=3D gen)
>  		return -ENODATA;

[Severity: Medium]
Should the __LIBETH_WORD_ACCESS branch also use READ_ONCE() when reading
desc?

idpf_xdp_parse_cqe() reads coherent DMA completion descriptors from
idpf_xdpsq_poll() without a dma_rmb(), checking the lower 16 bits
separately from upper_16_bits(val).  Without READ_ONCE(), the compiler can
still split or refetch the plain 32-bit load on little-endian builds.

That allows the same mixed-generation race on little-endian systems,
pairing a new generation bit with a stale q_head and corrupting XDP Tx
completion cleanup.

Since le32_to_cpu() is a no-op on little-endian, dropping the
#ifdef __LIBETH_WORD_ACCESS split and always using
le32_to_cpu(READ_ONCE(*(const __le32 *)desc)) protects both endiannesses
with no overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219002359.3255=
522-1-konstantin.ilichev@intel.com?part=3D5

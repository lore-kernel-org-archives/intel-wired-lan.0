Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49425606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 15:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pE3SjzJy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrWgLNaJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 249E341056;
	Fri, 18 Dec 2026 15:49:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VqvSC_zriAG5; Fri, 18 Dec 2026 15:49:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53C5F41071
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608980;
	b=LWAO15lKntM239yDiCHYX3yiNWLviTZbcPGVwdMxLvTDpMJesNIWeKud1yXt0bC/qBTr
	 1voqJxZrblX/whuEovtlVVmHzEjfTb+iU0/Qi/tbCYW57HhXUdS5e6kY9HzwDGAnMi4pz
	 tB9jfq/MpgRZuHkW8Biizkd7dE8JKxSPb6cmScPhOI++wd7Rmd7rKVL2DaYzwErxmgy0d
	 hPGSbpH1HWSScvOpTP2C6XHsLxAtGpEcL3LTxXqgdXHeCCXumDWQxRncbnll4B+3Ci45S
	 4rJeiylWveg5IvR+qUhHJ19KUVku7qR9HKJo782x0IBfcg26KtaEhnCVt9PjMxxXecA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=I5sOdZ8psYIQ4XWPc99zcL1OG96nndNhWYONZeoB2vY=;
	b=Oog3Iz9tQJz+JY9sTmY+j70IGMteFTAyHQQic9n0FR+yZq4DeJm5Ya1X6dernfdwHWbW
	 WpcSRmYoU4NUKy8IJvEFcyxCov4O6afnEpf9dR2GhlPhjEKh9ta0W2n6Pw1nlHoBWmMKn
	 HpYF4GRar2ftHbrBSBR3mIdbbcW4r7+ySdL8UwPe4yzQBd7eKsvqDZSzbrI96lBBlKDtC
	 m7aBQAv5LOtOoYQSiai3M1qcidRGxhEs3/MQ74C7hykp/ecn2zhfCHO6iBd6wYTRoN4DF
	 bE5bRR6jp/AQqLe1+k13OcHh9ipQFcCTsQo0EiZxto0USXR1BL3NjcNE3nNoGdAgkYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrWgLNaJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797608980;
	bh=I5sOdZ8psYIQ4XWPc99zcL1OG96nndNhWYONZeoB2vY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pE3SjzJyoERzJV3TC75+i7MD/EiNEyMV31AMQStfMm1wMEOq286DLClUqn4UzXbbo
	 xKdklyP7WJhJuCxhgQKMiD5Ba0xzjzhYJgUCTz2L2R4TS3jxuprF9qDeqKcn/l1HhJ
	 BpvT+WkjBPVvP2IrSfpuVysoOA35EPjEZsuW6lu/b4OP+h+kkaN9E3ARGHNNtHPBpS
	 M5aVJFXHhYICYaqrenfkhgqu3IbG1QK4EHMwhdzpRjmNd3orAf/jZ8Qbi4ZnbScM87
	 vlpRTzec6xYKmpkkO1lRiBpkCHFAfEvz7PP+Sz7nsyVmvRAKOuevcC0EMqkXWIuPg4
	 CTVIvKT4ZVjIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 53C5F41071;
	Fri, 18 Dec 2026 15:49:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C1C9C2B1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3A5840D6C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Up4Gc9O5ZL5Z for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 15:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B897640CE7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UrWgLNaJ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B897640CE7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:49:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC131414C0;
 Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8535C1F000DB;
 Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608976;
 bh=I5sOdZ8psYIQ4XWPc99zcL1OG96nndNhWYONZeoB2vY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UrWgLNaJapi+bpAtLronlp2ErpfxEIRSOt+7C/5Htnivjg/i2WWoMXPjsMo/dn8bJ
 Hp07ttuxgMye4W9NOKIJIOF6fbb987dbSIyKwfFCzfZZUsXNuAJqUfsEdFUp4+VlPZ
 5ujEI0Rn+r6e7iJorg6QHj98XgljhAkTYgO1ML2ctrxl9N8EMW0OTPiN22uKEl8CXd
 CNF5T88AbmfGwJXzUoIDqWcmzuI7SZMt48+HIVY8NR4A66HEbNuowC+MHOBJKfW8cF
 Sl9duHGCkBuIgKoxcn0tOa8ZWRWwAg1pK2ue0TfGh+H7vc//6RtHy4mMQbcmbuDCmk
 gYqVWQYJYmEuA==
Message-ID: <sashiko-outbox-278095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still
 have an XSK pool
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217154909.2455384-5-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-5-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:49:36 +0000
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
- [Medium] igb: data race between igb_rtnl_resume_task() and system
  __igb_resume()
--

commit 1c1c9b6ef64075ba95336072ed5146089d7867b5
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: keep the stack's Rx queues that still have an XSK pool

This commit adds igb_set_real_num_queues() and calls it from __igb_open()
and igb_rtnl_resume_task() so that lowering queue counts keeps the stack's
real Rx queue count up to the highest queue that still has a zero-copy XSK
pool.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 8d6a0dee69e76..b769ce9b7a3e7 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4202,9 +4225,7 @@ static void igb_rtnl_resume_task(struct work_struct=
 *work)
> =20
>  	rtnl_lock();
>  	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
> -		if (netif_set_real_num_queues(adapter->netdev,
> -					      adapter->num_tx_queues,
> -					      adapter->num_rx_queues))
> +		if (igb_set_real_num_queues(adapter))
>  			netdev_err(adapter->netdev,
>  				   "error setting real queue count\n");
>  		/* PCI error recovery unlinks them, igb_up() links them again */

[Severity: Medium]
Can igb_rtnl_resume_task() race with system resume on adapter->num_q_vector=
s,
adapter->num_rx_queues, and adapter->num_tx_queues?

When pci_pm_suspend() runtime-resumes the device before igb_suspend(),
__igb_resume(dev, true) queues adapter->rtnl_resume_task on the non-freezab=
le
system_wq, and __igb_shutdown() does not cancel or flush it.

During system resume, device_resume_early() re-enables runtime PM while the
device is still RPM_ACTIVE, so pm_runtime_get_sync() returns immediately.
Since __igb_resume(dev, false) runs igb_init_interrupt_scheme() without
adapter->rpm_lock or rtnl_lock(), igb_rtnl_resume_task() runs concurrently:

CPU0 (system resume)              CPU1 (kworker)
device_resume_early()
  pm_runtime_enable(dev)
__igb_resume(..., false)
  igb_init_interrupt_scheme()
    igb_set_interrupt_capability()
      adapter->num_q_vectors =3D ...
                                  igb_rtnl_resume_task()
                                    pm_runtime_get_sync()
                                    rtnl_lock()
    igb_alloc_q_vectors() fails
      adapter->num_rx_queues =3D 0
      adapter->num_tx_queues =3D 0
                                    igb_set_real_num_queues() <-- data race

igb_set_real_num_queues() can then read zeroed counts on allocation failure
(causing netif_set_real_num_queues() to fail with -EINVAL) or transient MSI=
-X
counts before an MSI fallback.  Canceling adapter->rtnl_resume_task in
__igb_shutdown() would prevent it from racing with system resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154909.2455=
384-1-antonio@mandelbit.com?part=3D4

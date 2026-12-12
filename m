Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D11606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BLLEJTKi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hny4EVv5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C92B80C68;
	Sat, 12 Dec 2026 01:21:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9xfgOpwR1NWO; Sat, 12 Dec 2026 01:21:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6B0B080C71
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797038506;
	b=QzSMRe4KXKf9B5vct1YlzQjTHUgDDMgJO2zErM0UGOWnKu2fILg5rEnHltfSTD9gxmk/
	 RiKgbHu6YODfkP0+mBovgE/QBj7b0OJ0nFlQHiJC6NurTbKIsfahgei4yV9Y8Dcu8NMhm
	 0G1zxceos3SQUDoxmKBdTlUs/vSgjlSnX9ZPtWfFwCsjAkNFG65NOkX6OC9WdCEh8zuXy
	 nYJQKpg/+fBwU34FccjaUXyNyDkw7dZW3fM/ySsW3nPMhf/gdZbmyvYd6yWIHS43rTwQ/
	 CTwuyvS7ntGxh477abJSrGpvIwEL4/WnbeFqENKxskXvM/DnmzXBJKxJqyz3KAKHLBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797038506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=YXyTy0EBHTAW8ePqVu5AW7CjNBo/UBqGOkUqsHZCwhg=;
	b=EiGaBVydQPz+zU5TkPy58+42gaV6X1Sp4qV1ZfrwE8VPZxQ6qT454SdDG6paSjhDjaYk
	 rdXgHr+D9oNG9BIbXu/2d0fL47xYmFJB2GsLxskzPzy/3Mj4H+/GrxG0L4MnHauN0SAmP
	 bq8j6WZlKN9yNeaGGpm79rGy1gVNSNsJa6cbODxDAoKjo0eLjB0Was+W2TBucC1kLqCOL
	 JDOVIi4sk0g4+vP+Uqct2c67QZ/b9f6AvUHDKhvexaIkuvR8DuxYWmn3Iy1HIzr4JpNAM
	 XHGvtAUGXzUoWepVV44v6sQ2nwcpDEXCqkoXNe+cI2dSi1aqD4w46IaWw9Z7egRBcMw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797038506;
	bh=YXyTy0EBHTAW8ePqVu5AW7CjNBo/UBqGOkUqsHZCwhg=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BLLEJTKiX3UL43bSCUYga9QwskXYpd+Q5NElfR353kSYakQ/krqHBYkHcyGg0kQ4j
	 AxZHIZb4ANHh9IhgHuXJW53kh2KN260g03tqCkFZ9aOOkJJSR2oJJySyLCLEXlnjyI
	 4daeGmyTUOkzH5qg7jbLQKrtCh6pyngtcz1G5Djl1K/e+I80ZiHJ3ExMf6XW6fT4bY
	 JIi9PHpX0MuFBlwZv+lWR9TgbWMVi+B00nVVWAlcVlYE5NxqzCvrRsyHzfftIocCOd
	 cbYWdESFhlhpZi1+eC0DunoX5uGxPts2XxdGdlXBgYVqLj4YFXZtliewfE8vvl+/2H
	 yRw83qVoNP8JA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B0B080C71;
	Sat, 12 Dec 2026 01:21:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BAAA36A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:21:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5BB2C40139
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:21:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qfTIqNXxuFxr for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:21:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60A194007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Hny4EVv5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60A194007C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:21:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9070540221;
 Sat, 12 Dec 2026 01:21:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619461F00936;
 Sat, 12 Dec 2026 01:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797038503;
 bh=YXyTy0EBHTAW8ePqVu5AW7CjNBo/UBqGOkUqsHZCwhg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Hny4EVv5ZLEYM6jbfXeoP3HLaZiO+OZyw8tq09n6iBFEZ7+wTUaMwrfGvyt0odQBW
 7Dx+f+5IuEgGCKiw2/9hhp52fxddtxU/0fbfYkZu73oqnZonhxnXK80D52E08qbzYf
 BCoFDy+p0tdEabwRpvsPL5XICsamwvqAvDJ1Ce6brpdgvsOZumMgu4B7dCm2uoMLuf
 vCsG7GWAKSoryKU8Tpkt3ygOnHCs07gYCWMtj9OtuAsvkZvFW1bnUwr32TrFDS1ATt
 eUmZ5wUZr1fbWQyuUcyY9HR7WgrRhE9RtgekHLcZ0OCvsuzFAm/D3aGjBUYiEvKKJn
 fuw6Q6uB1PptQ==
Message-ID: <sashiko-outbox-264860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 1/2] igc: restore hw_addr on resume after a
 failed register read
To: =?utf-8?b?RnJhbsOnb2lzLVhhdmllciBHc2VsbA==?= <fxgsell@gmail.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211012057.3209941-2-fxgsell@gmail.com>
References: <20261211012057.3209941-1-fxgsell@gmail.com>
 <20261211012057.3209941-2-fxgsell@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 01:21:43 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igc: __igc_resume() re-attaches dead device after igc_rd32()
  clears hw_addr
--

commit 942f3814d25b7c92ceb1b8646717ff0dfb3bdc80
Author: Fran=C3=A7ois-Xavier Gsell <fxgsell@gmail.com>

igc: restore hw_addr on resume after a failed register read

This commit restores hw->hw_addr from adapter->io_addr in __igc_resume()
after re-enabling the PCI device, so a suspend/resume cycle can recover
from a prior failed register read that cleared hw->hw_addr.

> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethe=
rnet/intel/igc/igc_main.c
> index 9d93b306cb815..3925c394186d2 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7592,6 +7592,9 @@ static int __igc_resume(struct device *dev, bool rp=
m)
>  	}
>  	pci_set_master(pdev);
> =20
> +	/* A failed register read may have cleared hw_addr. */
> +	WRITE_ONCE(hw->hw_addr, adapter->io_addr);
> +
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);

[Severity: Medium]
Can __igc_resume() re-attach a dead netdev if MMIO reads still return
all-ones during resume?

The netdev is already detached on entry to __igc_resume().  If MMIO loss
persists across suspend/resume while pci_device_is_present() stays true,
igc_reset() triggers igc_rd32(), which clears hw->hw_addr back to NULL
and calls netif_device_detach() on the already-detached netdev.

Neither igc_reset() nor __igc_open() checks hw->hw_addr, so __igc_open()
starts the queues and __igc_resume() then unconditionally calls
netif_device_attach(netdev).

Once hw->hw_addr is NULL, later igc_rd32() calls return early on
IGC_REMOVED(hw_addr) and never call netif_device_detach() again.  That
leaves the dead interface attached with bogus link reports and Tx hangs,
contrary to the commit message.

Checking IGC_REMOVED(READ_ONCE(hw->hw_addr)) after igc_reset() and
tearing down the interrupt scheme on failure would avoid opening queues
and re-attaching a dead device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211012057.3209=
941-1-fxgsell@gmail.com?part=3D1

Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3E4606A33E
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 11:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fEe1XJfG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAU8OAwn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D10B80F7B;
	Sun,  6 Dec 2026 11:37:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ouUL8Wd0-PAJ; Sun,  6 Dec 2026 11:37:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92D3D8106A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796557075;
	b=OycsxXI0UwFfiEoSQVC78CoGaMDcrHt6t1//kOBB71aQ3n0KXn3Nrtb8V3v50LDMxUpQ
	 dFMoF1isv9J70UAA7ncxwABvrZcuMJditOSDUPYT6gqprzXvaTJP5auscovWOpCgWe500
	 bCS/YiD0ApdtwhC3P8GrB6lIG2Qb77qLac/Otma2jDlWBbon/CRAQu5oWetyX1/80zB1/
	 qPyYEuuZZRk3Dk9mF5s7Lwy7dcff5LI0N3sZ/N2pTZz6TjZUtMOAj0B26KoLiC59PjaqS
	 fWJc4tEBBSAFgdTtEiOBJRk0Wcbpmsq7qpK3yt/ANhdv4xUebMFKx1tYRsRaz1UpLkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796557075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=iEtwbsGiEoQZIy4gqdqbYkIdM4juarUXWOaQVlP0JlQ=;
	b=jNEd4/NhrcGbF8JUYXeE8juQrps5nPvC/erOjL/rqEWUuW836tk+fs+bBOTUvwfdNxfl
	 CnLtGSVsDmRcQ12BYPkUDa6P9cDdVFVIYEujUsTurnKHMVKU17LNiE1vejF5LJ0EMwuco
	 VPVGvLhvlo1jm+UaYhlfZf7hyK58dFxY8LX8BszlFvMuk7TqSdMt1vRN25gfAjgMnZ8Yt
	 sD70cdhkYqlPPFbcTcCFo7lTwTcWDXSWwhZg+SlSB/gIIdVn8+f/bSPYORAahQUet9T1G
	 MuXAURYbtZl9cAyQUROaecZHgCiOjXZRKrwMrfLYIBTnTA5TLKee5gLu+Yd8pT+O/fQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796557075;
	bh=iEtwbsGiEoQZIy4gqdqbYkIdM4juarUXWOaQVlP0JlQ=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=fEe1XJfGwj2lExGSDQ6FO1d37NDAW/okfaRexyQl4gNQttYpRZWDTPiRLeby6Zjml
	 x8hYSNExwRPf8dvjFPnldPy62Jn/izYYgXKUHzLJAFILIwdXEzJJmqxhEpFcWhwZzy
	 jaIc4G6gsATh1XuGjOW2iC34sAJTY7tDqdj9IKwXOMCJeLdoXG74lMyx1jrK2nFasT
	 wQfFVhtKwZESS6p4ZsbZDzC8nrWQqoWw6Cnj5jTdzlHenjXWrQy4kdQX3vg7rVQFie
	 XzxPDn9Nmo74e0CIP51R/cBEzFGAPQFRTdfbaReTbJ3i8Lhojumaii7NciXK2766Lx
	 faqeg14EuoEsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92D3D8106A;
	Sun,  6 Dec 2026 11:37:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2BC05158
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:37:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1D9756061C
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:37:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lGVzdP8T69SX for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 11:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B90960612
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HAU8OAwn
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7B90960612
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 11:37:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 776AF601FB;
 Sun,  6 Dec 2026 11:37:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DEEB1F0092B;
 Sun,  6 Dec 2026 11:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796557068;
 bh=iEtwbsGiEoQZIy4gqdqbYkIdM4juarUXWOaQVlP0JlQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HAU8OAwnmhouqVUUw1N3iNFHgP5hQuOEWOMwC0saegLfYrD3vQJG6i3W07vI2enE2
 HXSUx+IoG5fSZYeoArkGXh0O8BjUOLKS3rrV6vWTSwaW2KL8Up5x0+1hzdjJljV4gm
 Q2UXgc8rx9k61hcMm7i7b98n6s5F4RxBBk314oF7lOSTU4WnXfIsZcylhInStWXQ+k
 rfsK+o3A1wHeYk7m0JvkeZ/aotNmnOXQfBuvt7vkdOjfg15OQOm1oKHYS6xuPYiJMi
 ttVuDeNkBGZipHXC/39V58dnt2iFjm/qJIJ6JEJSqyUr9wdAGPP8yVvCYcgqNCLnbP
 evXd5t9sI1OZg==
Message-ID: <sashiko-outbox-252381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a
 failed register read
To: =?utf-8?b?RnJhbsOnb2lzLVhhdmllciBHc2VsbA==?= <fxgsell@gmail.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261205113710.1833153-2-fxgsell@gmail.com>
References: <20261205113710.1833153-1-fxgsell@gmail.com>
 <20261205113710.1833153-2-fxgsell@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 11:37:47 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] igc: __igc_resume() re-attaches dead device after igc_rd32()
  clears hw_addr
- [Medium] igc: __igc_resume() restores hw_addr before
  pci_enable_device_mem()
- [Low] igc: unmarked store to hw_addr in __igc_resume() races with
  READ_ONCE()
--

commit 853967ef3eff4cdb85aad595eb8ba4400f22bff5
Author: Fran=C3=A7ois-Xavier Gsell <fxgsell@gmail.com>

igc: restore hw_addr on resume after a failed register read

This commit restores hw->hw_addr from adapter->io_addr in __igc_resume()
after checking pci_device_is_present() so register accesses can resume
after an earlier failed read cleared hw->hw_addr.

> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethe=
rnet/intel/igc/igc_main.c
> index 9d93b306cb815..cd24cb65fe007 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7585,6 +7585,10 @@ static int __igc_resume(struct device *dev, bool r=
pm)
> =20
>  	if (!pci_device_is_present(pdev))
>  		return -ENODEV;
> +
> +	/* A failed register read may have cleared hw_addr. */
> +	hw->hw_addr =3D adapter->io_addr;
> +
>  	err =3D pci_enable_device_mem(pdev);
>  	if (err) {
>  		netdev_err(netdev, "Cannot enable PCI device from suspend\n");

[Severity: Medium]
Can __igc_resume() still re-attach a dead device if MMIO reads continue to
return all-ones during resume?

If MMIO fails during igc_reset(), igc_rd32() clears hw->hw_addr to NULL and
calls netif_device_detach(), which is a no-op because __igc_shutdown()
already detached the netdev.  __igc_resume() then still runs __igc_open()
and calls netif_device_attach().

Once hw->hw_addr is NULL, later igc_rd32() calls return early on
IGC_REMOVED(hw_addr) and never call netif_device_detach() again, leaving
the interface attached with bogus link state and repeated Tx hangs.
Checking IGC_REMOVED(READ_ONCE(hw->hw_addr)) after igc_reset() and aborting
before __igc_open() and netif_device_attach() would avoid this.

[Severity: Medium]
Should hw->hw_addr be restored only after pci_enable_device_mem() and
igc_init_interrupt_scheme() succeed?

Unlike ixgbe, igc implements igc_runtime_resume() while userspace is active.
If PCI_COMMAND_MEMORY was cleared before suspend, pci_restore_state() leaves
MMIO disabled until pci_enable_device_mem() runs, allowing a concurrent PTP
read to see all-ones and clear hw->hw_addr back to NULL before igc_reset():

CPU0 (igc_runtime_resume)         CPU1 (PTP clock_gettime)
pci_restore_state()
  /* PCI_COMMAND_MEMORY clear */
hw->hw_addr =3D adapter->io_addr
                                  igc_ptp_gettimex64_i225()
                                    rd32(IGC_SYSTIML)
                                      readl() -> ~0  <-- MMIO still off
                                      hw->hw_addr =3D NULL
pci_enable_device_mem()
igc_reset()  /* hw_addr is NULL */

In addition, if pci_enable_device_mem() or igc_init_interrupt_scheme()
fails, __igc_resume() returns an error with hw->hw_addr left non-NULL on an
unenabled device.  Restoring hw->hw_addr right before igc_reset(), matching
igc_io_slot_reset(), avoids both issues.

[Severity: Low]
Does this plain store to hw->hw_addr introduce a data race with
READ_ONCE(hw->hw_addr) in igc_rd32() and wr32()?

During igc_runtime_resume(), PTP callbacks such as igc_ptp_gettimex64_i225()
call rd32() concurrently without shared locking, which can trigger KCSAN
reports under CONFIG_KCSAN_STRICT=3Dy.  Using WRITE_ONCE(hw->hw_addr,
adapter->io_addr) pairs with the existing READ_ONCE() readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205113710.1833=
153-1-fxgsell@gmail.com?part=3D1

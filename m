Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797E3606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 23:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=a1o8Pprb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ1bBmPq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 522BF6089E;
	Tue, 15 Dec 2026 23:42:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yrsc3zYN_8Fd; Tue, 15 Dec 2026 23:42:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E301608BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797378150;
	b=lCuPmoJVqOjdiZlV1dVmSz6yjRRvwUJLUNE0GiSAruMgJbgCGfI+O70DCEYV28ytzOat
	 rl1h/PrknhLtPxD3H9Ng0ppVbDl2ErbvfEvob1eMHLUcs5KCG6sEJJ4Kxx6b33YJE6bH5
	 8WtIVy9ntcAQ09FEOU/oX54GuXae7MF/sn4ScNNnQ+avi8zPwK1XsNOZeg1wL9KgOUPhv
	 89aYV3HVq1BlE68TsgFcFhYM3JoTwdvpDjMp/18BIEpHHr9N892ldsmI4m2PTe4jkoqPR
	 o4Am4h3Q3M7A9LcKKBmzAn00HuP6LqH3AwCQOV0ClWlHoNRXVTkXLyFv7jteGQ+TYEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797378150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=IY579pG5u2d+8M5BfOcySK5qGPGc7PH6NWumYjD85PU=;
	b=gRc1BRpt3kTeyAVF3Kp/M5x28Em0hoep8BODPNylNZy8moJv7uy7xhoA23YtP8EHN0t/
	 Zg5S1lLp+uPmlUyfkSCfx2di69cavLhgQoTIsYqtRpdBcqHojb3SfYqr04MyRCfi1cxnP
	 VTAvboy0o/LI7WpPmM30Y5FSO8XNnkZXc9tXDiyOqUNqlc4ZzhPVBQjMptooVzyfLRnOt
	 0rN+QEXBNdz0IexNYwZirEIGRn9nkvX+kNHVzOo/WtgtzuY5tnooIXsr+RCf8i/UuI7Us
	 jbqlVcwNNagSbt72Av9mYl/IUdaE+zpRRXzh0iTn12vT4wlWVbsoa2PdT8Kr7YFpKzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797378150;
	bh=IY579pG5u2d+8M5BfOcySK5qGPGc7PH6NWumYjD85PU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=a1o8Pprbox6Z5RJTj8qO9+GFo9WAvtatY4GwjJpUQvDf4tcEtLG2QOCg4UlDrftyQ
	 43BtEvqpOxRc7NDf5+JmFyyCs2nYN5j3t7inX7isi47URk50WgTn5qD6GVMVn3iUlU
	 vyem6MaHGsXtBA1Bus9tU09t6tQNcSlxNJtDeRr2noZwzEMJGwstpwsHWhvmTqGLas
	 ZwN339lLYqtZQGArPJZyDY9ZLdQ9Mn8hoTU82ZojiIjCw692Y6NHlDLyVV5xJ/uEud
	 kDbpuGdLoeSP/MwgAWlAwv1Eq4jsz8Pl1nGGL0LRxOFRriBoBEMuJ6rAOOMzD528UU
	 fFBV821dqN1aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E301608BE;
	Tue, 15 Dec 2026 23:42:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDF5F372
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DFC5C4066E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dTeaWWpFqSj7 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 23:42:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E547840662
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SZ1bBmPq
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E547840662
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:42:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C91DD45069;
 Tue, 15 Dec 2026 23:42:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE841F01565;
 Tue, 15 Dec 2026 23:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797378145;
 bh=IY579pG5u2d+8M5BfOcySK5qGPGc7PH6NWumYjD85PU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SZ1bBmPq95YRBRcQyWpjolm4wdMhIg0ZQ9WnzAqpa/HP73nRyMjyw1wiNkw9NAhtW
 whNDY1uEIe5fNppu2xP+s/ehk6CjPHMXZXOggihfGrFWCvYIUfsEoq54vAukRhfMCp
 leYQUUfUzl7a9X+xNu25vejUiMg5Hbt213CRea9zAeVDMhG890uN1jKd/uRfE7Id4k
 qzyFJaI6RZsiizQxwBVhPGrs4/ECSZahK/DfNYbbowTV7WNCbP7gsVoEYZC070oxfL
 Ztm0j73mBId9W1gjNmgxgHEDqrPrW0VomTtQnL4nRrcaCp6eThhGtK9DXdDsI6WaXh
 r5h4bNUoA8F6w==
Message-ID: <sashiko-outbox-271626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3 1/3] idpf: reset the device before removing
 the RDMA aux devices
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214234204.3449583-2-jmoroni@google.com>
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261214234204.3449583-2-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:42:25 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] idpf: WARN_REMOVE in idpf_remove() can be missed by concurrent
  irdma bind
--

commit a17200e6acd9bd280f750a0f4f1edab52b31cb8e
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit reorders hard reset handling to trigger and wait for the HW
reset before deinitializing the core and removing RDMA auxiliary devices,
and adds IIDC_RDMA_EVENT_AFTER_RESET and IIDC_RDMA_EVENT_WARN_REMOVE
notifications for irdma.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/et=
hernet/intel/idpf/idpf_main.c
> index 21be83dc82b1b..30c9ccd4cb839 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_main.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
> @@ -134,6 +134,11 @@ static void idpf_remove(struct pci_dev *pdev)
>  	if (adapter->num_vfs)
>  		idpf_sriov_configure(pdev, 0);
> =20
> +	/* The reset task cannot run any more. Tell the RDMA driver not to wait
> +	 * for a reset while its devices are removed.
> +	 */
> +	idpf_idc_issue_reset_event(adapter->cdev_info,
> +				   IIDC_RDMA_EVENT_WARN_REMOVE);
>  	idpf_vc_core_deinit(adapter);
> =20
>  	/* Be a good citizen and leave the device clean on exit */

[Severity: Low]
Can a concurrent irdma bind miss IIDC_RDMA_EVENT_WARN_REMOVE here and stall
idpf_remove()?

If no auxiliary driver is bound when idpf_idc_issue_reset_event() runs, it
drops IIDC_RDMA_EVENT_WARN_REMOVE without recording any removal state on
cdev_info.  Because cdev_info->adev->dev.type is NULL, __device_driver_lock=
()
does not acquire the parent PCI device lock during auxiliary probe, so a
concurrent modprobe irdma or auxiliary sysfs bind can still probe while
idpf_vc_core_deinit() is running:

CPU0 (idpf_remove)                 CPU1 (irdma bind)
idpf_idc_issue_reset_event(
  ..., IIDC_RDMA_EVENT_WARN_REMOVE)
  !adev->dev.driver -> returns
idpf_vc_core_deinit()
  idpf_ptp_release()
                                   ig3rdma_core_probe()
                                     irdma_ctrl_init_hw()
                                     idpf_idc_vport_dev_ctrl(..., true)
                                       ig3rdma_vport_probe()
  idpf_deinit_task()
    idpf_vport_dealloc()
      ig3rdma_vport_remove()
        destroy CQP fails
        idpf_idc_request_reset()
        irdma_wait_hw_reset()      <-- stalls 30s
  idpf_idc_deinit_core_aux_device()

Because idpf_deinit_task() tears down vport auxiliary devices before
idpf_idc_deinit_core_aux_device() runs ig3rdma_core_remove(), a destroy CQP
timeout during vport teardown requests a reset that idpf_vc_event_task()
ignores (IDPF_REMOVE_IN_PROG is set), blocking idpf_remove() in
irdma_wait_hw_reset() for the full 30-second timeout.  Recording persistent
removal state on cdev_info or unplugging the core auxiliary device before
vport teardown would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234204.3449=
583-1-jmoroni@google.com?part=3D1

Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2695606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 15:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QlApueYb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSfIodBZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BA3340C28;
	Tue, 15 Dec 2026 15:16:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uzuQE4qI4vLV; Tue, 15 Dec 2026 15:16:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AA7240C64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347814;
	b=YvP6pQiHyuPurISSvTV/EFRr9TYC66JwC+7wa0iaitDShciJpT2K1uLo1cK1Y32I/gGi
	 1CCwA6ZTeRPzm8q7cYGjfrNhKEjdGzNnUMVawTbn3geMgYLtnVLsoKjcjys8i6eD5xRMO
	 xohCKDlTbfXg3I+LdjRepUIhMBUFUOLnKPmws73Uf/F3y6EAEDrIFfSQp1ciVT6hgSupb
	 C9ecPa+DVdhoR5C9UH/Ejnrmg6SzgEo6oGjUeWSop0MVSG4F4j9wS0J3kSf4E4LriQ2kI
	 g0vxjSb+Rn+OX9ElJbtd8WuPLz6rlEqL6SKJMc3tAHUIR9r0a0zup4IE+osSBcaiwJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347814;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=q5PfrUX2CxqHj7Q/p9pVtCuLRsQURJnmXcEJc2uBULA=;
	b=Q5ERSAqxEoROY2DPNsSFh7f73fPaO3/ov10moF6Z46LMB3KNWsuqgYIWdyV18zb4VQ+B
	 NrlL38EpqN3WNbkbDl5ukaOh5LPFZwlIQjcJLg3mfNq7eF3h6rhHp092FFl1r0LIlolJA
	 flwJyBH78WP/c2At9ETT0ZG7eumZqhqSPJYFA7akem5ujCXuo7w3hWmzTOHijL2RZujue
	 6fHfucL21kuFdVwr2Zt2EWLZRPjNypSfg4y8jpE3P5e18OMOXmjOo2H1Pm+1V9thq+4f2
	 HkaRqfXOuaXmAF3dPD1F+OIoeiAX2gQhIIIQrKyhj2so381O3ngk3DHnyGv82Eu9EvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSfIodBZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797347814;
	bh=q5PfrUX2CxqHj7Q/p9pVtCuLRsQURJnmXcEJc2uBULA=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=QlApueYbQXFuB5T1/oOwz1FJYqxf61lcZWO/6Yvi5NNNZOCpU1SQHagYX7mI94ZXf
	 QUWOyOytWhHTXg1cz3qVvO6ZSKHGeoY1M5FAzo/WH/SWFyicZYzAjqiSJ9CHu4AJah
	 dEUAP+T5BjhFkgbmGrtvftgX75LixbgqYWU5ob6Vtq5QXNiZR2oLq/os+vWz7shUzS
	 ZyBaaXjvGRDhhEDBrgZOwB7LGVgwrB0/gCwQPCzjIjA/ya0iIk9GhaixQFl2uXCMUO
	 uzsFl1zFAy1XmeT08+WtjplCTWNsdyQbWRlfmlW37eKm6kerBeGpjip0L/yKo7rGUv
	 qpy6iz0iKeXbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AA7240C64;
	Tue, 15 Dec 2026 15:16:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 40B02F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:16:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26B9D40C64
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eP5J89TFw6nQ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 15:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1166840C28
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NSfIodBZ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1166840C28
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 15:16:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CA3160CED;
 Tue, 15 Dec 2026 15:16:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F9A1F00936;
 Tue, 15 Dec 2026 15:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347811;
 bh=q5PfrUX2CxqHj7Q/p9pVtCuLRsQURJnmXcEJc2uBULA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=NSfIodBZIOxPJH8fSzt5JzhN/8yJ3OibffZp5TVBpSlvF5iEUZK37sfaSyW9UPqRG
 dGjB3NaLnHVE4iyY2bVEgVbx67NixQtbyXU6DZmJusVHjNHWTbZLeggZjyrOe1vdWB
 jSJB57IsMGjjUQjYoFZMH9e5a9rW3X06NiFt5hApT+9t3mMInDsxX3f1ZBnDo5lfZB
 oHO5pqKpiq7PSzvmQZQhKyV+FL0b0CQ9mYY1LnOVWIX+VXaHz1bEneW96eCd7KJCxn
 9bd1Ws6aEmzGc5I6pVvngtLAXc7srbWxsebTBHRsT6wVC0L/DHUcu0kGd0HOETSSgJ
 LDABllfjTBzmg==
Message-ID: <sashiko-outbox-270924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 3/4] idpf: robustify optimal NUMA node ID
 picking when configuring XDPSQs
To: "Alexander Lobakin" <aleksander.lobakin@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215150523.1754126-4-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
 <20261215150523.1754126-4-aleksander.lobakin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:16:50 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] idpf: CPU hotplug race in idpf_xdpsq_nid() fallback can OOB
  cpu_to_mem()
- [Low] idpf: idpf_xdpsq_nid() fallback passes NUMA_NO_NODE, skipping
  NUMA locality
--

commit f8ffb2993772a378cf2cdd21f2dce72a73452835
Author: Alexander Lobakin <aleksander.lobakin@intel.com>

idpf: robustify optimal NUMA node ID picking when configuring XDPSQs

This commit adds idpf_xdpsq_nid() to pick a NUMA memory node for XDP Tx
queue timer allocations by wrapping the queue index around nr_cpu_ids,
checking online CPUs along the queue stride, and falling back to
cpumask_local_spread().

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet=
/intel/idpf/xdp.c
> index 48320ea004dfb..93d337cd2e248 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
> @@ -149,22 +149,43 @@ void idpf_xdp_copy_prog_to_rqs(const struct idpf_q_=
vec_rsrc *rsrc,
> =20
>  static void idpf_xdp_tx_timer(struct work_struct *work);
> =20
> +static int idpf_xdpsq_nid(u32 cpu, u32 num)
> +{
> +	int nid =3D NUMA_NO_NODE;
> +
> +	cpus_read_lock();
> +
> +	for (u32 i =3D cpu % nr_cpu_ids; i < nr_cpu_ids; i +=3D num) {
> +		if (cpu_online(i)) {
> +			nid =3D cpu_to_mem(i);
> +			break;
> +		}
> +	}
> +
> +	cpus_read_unlock();
> +
> +	if (nid !=3D NUMA_NO_NODE)
> +		return nid;
> +
> +	return cpu_to_mem(cpumask_local_spread(cpu, NUMA_NO_NODE));
> +}

[Severity: Medium]
Can dropping cpus_read_lock() before cpumask_local_spread() cause an
out-of-bounds read in cpu_to_mem()?

cpumask_local_spread() does not acquire cpus_read_lock() internally.
If all CPUs in the queue stride are offline and another CPU goes offline
during the fallback, cpumask_local_spread() can return nr_cpu_ids:

CPU0                              CPU1
idpf_xdpsq_nid()
  cpus_read_unlock()
  cpumask_local_spread()
    i %=3D num_online_cpus()
                                  cpu_down()
                                    /* clears bit in cpu_online_mask */
    sched_numa_find_nth_cpu()
      cpumask_nth_and()           /* returns nr_cpu_ids */
    WARN_ON(cpu >=3D nr_cpu_ids)
  cpu_to_mem(nr_cpu_ids)          <-- out-of-bounds per-CPU read

Even when cpumask_local_spread() returns a valid CPU, that CPU can go
offline before cpu_to_mem() reads it.  Keeping cpus_read_lock() held
across cpumask_local_spread() and cpu_to_mem(), for example with
guard(cpus_read_lock)(), avoids both races.

[Severity: Low]
Does passing NUMA_NO_NODE to cpumask_local_spread() actually pick the
closest online CPU as the commit message describes?

When node is NUMA_NO_NODE, sched_numa_find_nth_cpu() bypasses NUMA
distance ordering and calls cpumask_nth_and(cpu, cpus, cpu_online_mask),
picking the (cpu % num_online_cpus())-th online CPU starting from CPU 0.
Passing the device NUMA node instead, such as
dev_to_node(&vport->adapter->pdev->dev), would preserve NUMA locality on
the fallback path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215150523.1754=
126-1-aleksander.lobakin@intel.com?part=3D3
